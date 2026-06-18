'use client'

import { useEffect, useState, useCallback, useRef } from 'react'
import { supabase, type Lesson, type Word } from '@/lib/supabase'

type Tab = 'lessons' | 'flash' | 'quiz'
type Lang = 'fr' | 'en'

interface QuizQ {
  word: Word
  options: string[]
  answer: string
}

function getDeviceId(): string {
  if (typeof window === 'undefined') return ''
  let id = localStorage.getItem('device_id')
  if (!id) {
    id = crypto.randomUUID()
    localStorage.setItem('device_id', id)
  }
  return id
}

function speak(text: string, lang: Lang) {
  if (typeof window === 'undefined' || !window.speechSynthesis) return
  const targetLang = lang === 'fr' ? 'fr' : 'en'
  const doSpeak = () => {
    const u = new SpeechSynthesisUtterance(text)
    const voices = window.speechSynthesis.getVoices()
    const match = voices.find(v => v.lang.toLowerCase().startsWith(targetLang))
    if (match) u.voice = match
    u.lang = lang === 'fr' ? 'fr-FR' : 'en-US'
    u.rate = 0.85
    window.speechSynthesis.cancel()
    setTimeout(() => window.speechSynthesis.speak(u), 150)
  }
  const voices = window.speechSynthesis.getVoices()
  if (voices.length === 0) {
    window.speechSynthesis.onvoiceschanged = () => {
      window.speechSynthesis.onvoiceschanged = null
      doSpeak()
    }
  } else {
    doSpeak()
  }
}

const ACCENT: Record<Lang, string> = { fr: '#185ea5', en: '#d84315' }
const BG_ACTIVE: Record<Lang, string> = { fr: '#e8f0fe', en: '#fff3e0' }
const BORDER_ACTIVE: Record<Lang, string> = { fr: '#b3d0f5', en: '#ffcc80' }

export default function App() {
  const [lang, setLang] = useState<Lang>('fr')
  const [tab, setTab] = useState<Tab>('lessons')
  const [lessons, setLessons] = useState<Lesson[]>([])
  const [loading, setLoading] = useState(true)

  // Lessons tab
  const [activeLesson, setActiveLesson] = useState<Lesson | null>(null)
  const [lessonWords, setLessonWords] = useState<Word[]>([])

  // Flash tab
  const [flashLessonId, setFlashLessonId] = useState('')
  const [flashQueue, setFlashQueue] = useState<Word[]>([])
  const [flashIdx, setFlashIdx] = useState(0)
  const [flashFlipped, setFlashFlipped] = useState(false)
  const [flashDone, setFlashDone] = useState(false)

  // Quiz tab
  const [quizLessonId, setQuizLessonId] = useState('')
  const [quizQs, setQuizQs] = useState<QuizQ[]>([])
  const [quizIdx, setQuizIdx] = useState(0)
  const [quizScore, setQuizScore] = useState(0)
  const [quizAnswered, setQuizAnswered] = useState<string | null>(null)
  const [quizDone, setQuizDone] = useState(false)

  const accent = ACCENT[lang]

  useEffect(() => {
    loadLessons(lang)
  }, [lang])

  async function loadLessons(l: Lang) {
    setLoading(true)
    setActiveLesson(null)
    const { data } = await supabase
      .from('lessons')
      .select('*')
      .eq('language', l)
      .order('order_index')
    const ls = (data as Lesson[]) || []
    setLessons(ls)
    if (ls.length > 0) {
      setFlashLessonId(ls[0].id)
      setQuizLessonId(ls[0].id)
    }
    setLoading(false)
  }

  async function fetchWords(lessonId: string): Promise<Word[]> {
    const { data } = await supabase
      .from('words')
      .select('*')
      .eq('lesson_id', lessonId)
      .order('order_index')
    return (data as Word[]) || []
  }

  async function openLesson(lesson: Lesson) {
    const w = await fetchWords(lesson.id)
    setLessonWords(w)
    setActiveLesson(lesson)
  }

  async function initFlash(lessonId: string) {
    const w = await fetchWords(lessonId)
    setFlashQueue([...w].sort(() => Math.random() - 0.5))
    setFlashIdx(0)
    setFlashFlipped(false)
    setFlashDone(false)
  }

  async function initQuiz(lessonId: string) {
    const w = await fetchWords(lessonId)
    const qs: QuizQ[] = []
    w.forEach(word => {
      const wrong = w.filter(x => x.id !== word.id).sort(() => Math.random() - 0.5).slice(0, 3)
      if (wrong.length < 3) return
      const options = [...wrong.map(x => x.translation_sk), word.translation_sk].sort(() => Math.random() - 0.5)
      qs.push({ word, options, answer: word.translation_sk })
    })
    setQuizQs(qs.sort(() => Math.random() - 0.5))
    setQuizIdx(0)
    setQuizScore(0)
    setQuizAnswered(null)
    setQuizDone(false)
  }

  useEffect(() => { if (flashLessonId) initFlash(flashLessonId) }, [flashLessonId])
  useEffect(() => { if (quizLessonId) initQuiz(quizLessonId) }, [quizLessonId])

  useEffect(() => {
    if (quizQs.length > 0 && !quizDone && quizAnswered === null) {
      speak(quizQs[quizIdx].word.word, lang)
    }
  }, [quizIdx, quizQs.length])

  function flipCard() {
    const next = !flashFlipped
    setFlashFlipped(next)
    if (next) speak(flashQueue[flashIdx].word, lang)
  }

  function rateCard(ok: boolean) {
    if (!ok) setFlashQueue(q => [...q, q[flashIdx]])
    const next = flashIdx + 1
    if (next >= flashQueue.length) { setFlashDone(true); return }
    setFlashIdx(next)
    setFlashFlipped(false)

    // save progress
    const deviceId = getDeviceId()
    supabase.rpc('upsert_progress', {
      p_device_id: deviceId,
      p_word_id: flashQueue[flashIdx].id,
      p_correct: ok ? 1 : 0,
      p_incorrect: ok ? 0 : 1,
    }).then(() => {})
  }

  function answerQuiz(chosen: string) {
    if (quizAnswered !== null) return
    setQuizAnswered(chosen)
    if (chosen === quizQs[quizIdx].answer) setQuizScore(s => s + 1)
  }

  function nextQ() {
    const next = quizIdx + 1
    if (next >= quizQs.length) { setQuizDone(true); return }
    setQuizIdx(next)
    setQuizAnswered(null)
  }

  const switchLang = () => {
    const next: Lang = lang === 'fr' ? 'en' : 'fr'
    setLang(next)
    setTab('lessons')
  }

  const tabLabel = (t: Tab) => {
    if (lang === 'fr') return t === 'lessons' ? '📚 Leçons' : t === 'flash' ? '🃏 Flashcards' : '❓ Quiz'
    return t === 'lessons' ? '📚 Lekcie' : t === 'flash' ? '🃏 Kartičky' : '❓ Kvíz'
  }

  return (
    <div style={{ maxWidth: 480, margin: '0 auto', background: '#fff', minHeight: '100vh', display: 'flex', flexDirection: 'column' }}>

      {/* ── HEADER ── */}
      <div style={{ background: '#fff', borderBottom: '1px solid #e8e8e0', padding: '1rem 1.25rem 0.75rem', position: 'sticky', top: 0, zIndex: 10 }}>
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', marginBottom: 4 }}>
          <h1 style={{ fontSize: 19, fontWeight: 700, color: '#1a1a1a' }}>
            {lang === 'fr' ? '🇫🇷 Français' : '🇬🇧 English'}
          </h1>
          <button
            onClick={switchLang}
            style={{ fontSize: 13, padding: '5px 12px', border: '1px solid #ddd', borderRadius: 20, background: '#f5f5f0', color: '#444', fontWeight: 600 }}
          >
            {lang === 'fr' ? '🇬🇧 Switch EN' : '🇫🇷 Switch FR'}
          </button>
        </div>
        <p style={{ fontSize: 13, color: '#999' }}>
          {lang === 'fr' ? 'Učíme sa francúzsky — začiatočník' : 'Learn English — začiatočník / beginner'}
        </p>
        <div style={{ display: 'flex', gap: 6, marginTop: 10 }}>
          {(['lessons', 'flash', 'quiz'] as Tab[]).map(t => (
            <button
              key={t}
              onClick={() => setTab(t)}
              style={{
                flex: 1, padding: '9px 4px', fontSize: 12,
                border: `1px solid ${tab === t ? BORDER_ACTIVE[lang] : '#ddd'}`,
                borderRadius: 10,
                background: tab === t ? BG_ACTIVE[lang] : 'transparent',
                color: tab === t ? accent : '#666',
                fontWeight: tab === t ? 700 : 400,
              }}
            >
              {tabLabel(t)}
            </button>
          ))}
        </div>
      </div>

      {/* ── CONTENT ── */}
      <div style={{ flex: 1, padding: '1rem 1.25rem 2rem', overflowY: 'auto' }}>
        {loading ? (
          <div style={{ textAlign: 'center', padding: '3rem', color: '#aaa', fontSize: 15 }}>
            ⏳ {lang === 'fr' ? 'Chargement...' : 'Načítavam...'}
          </div>
        ) : tab === 'lessons' ? (
          <LessonsTab
            lessons={lessons}
            activeLesson={activeLesson}
            words={lessonWords}
            lang={lang}
            accent={accent}
            onOpen={openLesson}
            onBack={() => setActiveLesson(null)}
            onSpeak={w => speak(w, lang)}
          />
        ) : tab === 'flash' ? (
          <FlashTab
            lessons={lessons}
            lessonId={flashLessonId}
            queue={flashQueue}
            idx={flashIdx}
            flipped={flashFlipped}
            done={flashDone}
            lang={lang}
            accent={accent}
            onLessonChange={id => { setFlashLessonId(id) }}
            onFlip={flipCard}
            onRate={rateCard}
            onRestart={() => initFlash(flashLessonId)}
            onSpeak={() => flashIdx < flashQueue.length && speak(flashQueue[flashIdx].word, lang)}
          />
        ) : (
          <QuizTab
            lessons={lessons}
            lessonId={quizLessonId}
            questions={quizQs}
            idx={quizIdx}
            score={quizScore}
            answered={quizAnswered}
            done={quizDone}
            lang={lang}
            accent={accent}
            onLessonChange={id => { setQuizLessonId(id) }}
            onAnswer={answerQuiz}
            onNext={nextQ}
            onRestart={() => initQuiz(quizLessonId)}
          />
        )}
      </div>
    </div>
  )
}

// ──────────────────────────────────────────────
// LESSONS TAB
// ──────────────────────────────────────────────
function LessonsTab({ lessons, activeLesson, words, lang, accent, onOpen, onBack, onSpeak }: {
  lessons: Lesson[], activeLesson: Lesson | null, words: Word[], lang: Lang, accent: string,
  onOpen: (l: Lesson) => void, onBack: () => void, onSpeak: (w: string) => void
}) {
  if (activeLesson) {
    return (
      <div>
        <button onClick={onBack} style={{ display: 'flex', alignItems: 'center', gap: 6, fontSize: 14, color: accent, border: 'none', background: 'none', marginBottom: 16, padding: 0, fontWeight: 600 }}>
          ← {lang === 'fr' ? 'Retour' : 'Späť'}
        </button>
        <h2 style={{ fontSize: 17, fontWeight: 700, marginBottom: 4 }}>{activeLesson.icon} {activeLesson.title}</h2>
        <p style={{ fontSize: 12, color: '#999', marginBottom: 14 }}>
          {words.length} {lang === 'fr' ? 'mots — 🔊 pour entendre' : 'slov — 🔊 pre výslovnosť'}
        </p>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
          {words.map(w => (
            <div key={w.id} style={{ background: '#fff', border: '1px solid #e8e8e0', borderRadius: 14, padding: '1rem 1.25rem', display: 'flex', alignItems: 'center', gap: 12 }}>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 17, fontWeight: 600 }}>{w.word}</div>
                {w.pronunciation && <div style={{ fontSize: 13, color: accent, fontStyle: 'italic', marginTop: 2 }}>[{w.pronunciation}]</div>}
                <div style={{ fontSize: 14, color: '#555', marginTop: 3 }}>{w.translation_sk}</div>
                {w.example && <div style={{ fontSize: 12, color: '#999', fontStyle: 'italic', marginTop: 4 }}>{w.example}</div>}
              </div>
              <button
                onClick={() => onSpeak(w.word)}
                style={{ border: 'none', background: '#f0f0f0', borderRadius: '50%', width: 40, height: 40, fontSize: 18, flexShrink: 0 }}
                aria-label="écouter"
              >🔊</button>
            </div>
          ))}
        </div>
      </div>
    )
  }

  return (
    <div>
      <p style={{ fontSize: 13, color: '#999', marginBottom: 14 }}>
        {lang === 'fr' ? 'Choisissez une leçon :' : 'Vyberte tému:'}
      </p>
      <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
        {lessons.map(l => (
          <div
            key={l.id}
            onClick={() => onOpen(l)}
            style={{ background: '#fff', border: '1px solid #e8e8e0', borderRadius: 14, padding: '0.875rem 1rem', display: 'flex', alignItems: 'center', gap: 12, cursor: 'pointer' }}
          >
            <div style={{ width: 40, height: 40, borderRadius: 10, background: '#f5f5f0', display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 20, flexShrink: 0 }}>
              {l.icon}
            </div>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 15, fontWeight: 600 }}>{l.title}</div>
            </div>
            <span style={{ fontSize: 12, background: '#e8f5e9', color: '#2e7d32', padding: '3px 10px', borderRadius: 20, fontWeight: 600 }}>
              →
            </span>
          </div>
        ))}
      </div>
    </div>
  )
}

// ──────────────────────────────────────────────
// FLASH TAB
// ──────────────────────────────────────────────
function FlashTab({ lessons, lessonId, queue, idx, flipped, done, lang, accent, onLessonChange, onFlip, onRate, onRestart, onSpeak }: {
  lessons: Lesson[], lessonId: string, queue: Word[], idx: number, flipped: boolean, done: boolean,
  lang: Lang, accent: string,
  onLessonChange: (id: string) => void, onFlip: () => void, onRate: (ok: boolean) => void,
  onRestart: () => void, onSpeak: () => void
}) {
  const word = queue[idx]

  return (
    <div>
      <select
        value={lessonId}
        onChange={e => onLessonChange(e.target.value)}
        style={{ width: '100%', padding: '10px 14px', border: '1px solid #ddd', borderRadius: 12, fontSize: 14, marginBottom: 16, background: '#fff', color: '#1a1a1a', appearance: 'none' }}
      >
        {lessons.map(l => <option key={l.id} value={l.id}>{l.icon} {l.title}</option>)}
      </select>

      {done ? (
        <div style={{ textAlign: 'center', padding: '2.5rem 1rem' }}>
          <div style={{ fontSize: 52 }}>🎉</div>
          <p style={{ fontSize: 18, fontWeight: 700, marginTop: 12 }}>{lang === 'fr' ? 'Terminé !' : 'Hotovo!'}</p>
          <p style={{ color: '#888', marginTop: 6 }}>{lang === 'fr' ? 'Toutes les cartes passées.' : 'Prešli ste všetky kartičky.'}</p>
          <button onClick={onRestart} style={{ marginTop: 20, padding: '12px 28px', border: '1px solid #ddd', borderRadius: 12, background: '#fff', fontSize: 15, fontWeight: 600 }}>
            🔄 {lang === 'fr' ? 'Recommencer' : 'Znova'}
          </button>
        </div>
      ) : !word ? null : (
        <>
          {/* Card */}
          <div
            className="flip-card"
            onClick={onFlip}
            style={{ height: 220, marginBottom: 16, cursor: 'pointer', userSelect: 'none' }}
          >
            <div className={`flip-inner ${flipped ? 'flipped' : ''}`} style={{ width: '100%', height: '100%' }}>
              {/* Front */}
              <div className="flip-face" style={{ borderRadius: 16, border: '1px solid #e8e8e0', background: '#f8f8f5', display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', padding: '1.5rem' }}>
                <div style={{ fontSize: 30, fontWeight: 700, textAlign: 'center' }}>{word.word}</div>
                {word.pronunciation && <div style={{ fontSize: 15, color: accent, fontStyle: 'italic', marginTop: 8 }}>[{word.pronunciation}]</div>}
                <div style={{ fontSize: 13, color: '#bbb', marginTop: 10 }}>
                  {lang === 'fr' ? 'Appuyez pour voir' : 'Kliknite pre preklad'}
                </div>
              </div>
              {/* Back */}
              <div className="flip-face flip-back" style={{ borderRadius: 16, border: '1px solid #e8e8e0', background: '#fff', display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', padding: '1.5rem' }}>
                <div style={{ fontSize: 24, fontWeight: 600, textAlign: 'center' }}>{word.translation_sk}</div>
                {word.example && <div style={{ fontSize: 13, color: '#888', fontStyle: 'italic', marginTop: 10, textAlign: 'center' }}>{word.example}</div>}
              </div>
            </div>
          </div>

          {/* Controls */}
          {flipped ? (
            <div style={{ display: 'flex', gap: 8, marginBottom: 12 }}>
              <button onClick={() => onRate(false)} style={{ flex: 1, padding: 12, border: '1px solid #f5c6c6', borderRadius: 12, background: '#fff5f5', color: '#c0392b', fontSize: 14, fontWeight: 600 }}>
                ✗ {lang === 'fr' ? 'À revoir' : 'Nevedel/a'}
              </button>
              <button onClick={onSpeak} style={{ padding: '12px 16px', border: '1px solid #ddd', borderRadius: 12, background: '#f0f0f0', fontSize: 18 }}>
                🔊
              </button>
              <button onClick={() => onRate(true)} style={{ flex: 1, padding: 12, border: '1px solid #b7dfb8', borderRadius: 12, background: '#f0faf0', color: '#27ae60', fontSize: 14, fontWeight: 600 }}>
                ✓ {lang === 'fr' ? 'Su !' : 'Vedel/a!'}
              </button>
            </div>
          ) : (
            <button onClick={onSpeak} style={{ width: '100%', padding: 12, border: '1px solid #ddd', borderRadius: 12, background: '#f5f5f0', fontSize: 14, marginBottom: 12, color: '#444' }}>
              🔊 {lang === 'fr' ? 'Écouter la prononciation' : 'Počuť výslovnosť'}
            </button>
          )}

          <p style={{ textAlign: 'center', fontSize: 13, color: '#aaa', fontWeight: 600 }}>
            {idx + 1} / {queue.length}
          </p>
        </>
      )}
    </div>
  )
}

// ──────────────────────────────────────────────
// QUIZ TAB
// ──────────────────────────────────────────────
function QuizTab({ lessons, lessonId, questions, idx, score, answered, done, lang, accent, onLessonChange, onAnswer, onNext, onRestart }: {
  lessons: Lesson[], lessonId: string, questions: QuizQ[], idx: number, score: number,
  answered: string | null, done: boolean, lang: Lang, accent: string,
  onLessonChange: (id: string) => void, onAnswer: (a: string) => void,
  onNext: () => void, onRestart: () => void
}) {
  const q = questions[idx]
  const pct = questions.length > 0 ? Math.round(idx / questions.length * 100) : 0
  const finalPct = questions.length > 0 ? Math.round(score / questions.length * 100) : 0

  return (
    <div>
      <select
        value={lessonId}
        onChange={e => onLessonChange(e.target.value)}
        style={{ width: '100%', padding: '10px 14px', border: '1px solid #ddd', borderRadius: 12, fontSize: 14, marginBottom: 16, background: '#fff', color: '#1a1a1a', appearance: 'none' }}
      >
        {lessons.map(l => <option key={l.id} value={l.id}>{l.icon} {l.title}</option>)}
      </select>

      {done ? (
        <div style={{ textAlign: 'center', padding: '2rem 1rem' }}>
          <div style={{ fontSize: 52 }}>{finalPct >= 80 ? '🏆' : finalPct >= 50 ? '👍' : '💪'}</div>
          <div style={{ fontSize: 48, fontWeight: 700, color: accent, marginTop: 8 }}>{score}/{questions.length}</div>
          <p style={{ fontSize: 16, color: '#555', marginTop: 8 }}>
            {finalPct >= 80 ? (lang === 'fr' ? 'Excellent !' : 'Výborne!') : finalPct >= 50 ? (lang === 'fr' ? 'Bien !' : 'Dobre!') : (lang === 'fr' ? 'Continuez !' : 'Cvičte ďalej!')}
          </p>
          <button onClick={onRestart} style={{ marginTop: 20, padding: '12px 28px', border: '1px solid #ddd', borderRadius: 12, background: '#fff', fontSize: 15, fontWeight: 600 }}>
            🔄 {lang === 'fr' ? 'Recommencer' : 'Znova'}
          </button>
        </div>
      ) : !q ? null : (
        <>
          {/* Progress bar */}
          <div style={{ height: 5, background: '#eee', borderRadius: 3, marginBottom: 14, overflow: 'hidden' }}>
            <div style={{ height: '100%', width: `${pct}%`, background: accent, borderRadius: 3, transition: 'width 0.3s' }} />
          </div>

          <p style={{ fontSize: 13, color: '#999', marginBottom: 14, fontWeight: 600 }}>
            {lang === 'fr' ? `Question ${idx + 1}/${questions.length} — Score : ${score}` : `Otázka ${idx + 1}/${questions.length} — Skóre: ${score}`}
          </p>

          <div style={{ fontSize: 15, fontWeight: 600, marginBottom: 16, lineHeight: 1.5 }}>
            {lang === 'fr' ? 'Que signifie en slovaque :' : 'Čo znamená po slovensky:'}
            <br />
            <span style={{ fontSize: 26, fontWeight: 700, color: accent }}>{q.word.word}</span>
            {q.word.pronunciation && <span style={{ fontSize: 14, color: '#bbb', fontStyle: 'italic', display: 'block' }}>[{q.word.pronunciation}]</span>}
          </div>

          <div style={{ display: 'flex', flexDirection: 'column', gap: 8, marginBottom: 16 }}>
            {q.options.map(opt => {
              let bg = '#fff', border = '1px solid #e8e8e0', color = '#1a1a1a'
              if (answered !== null) {
                if (opt === q.answer) { bg = '#e8f5e9'; border = '1px solid #81c784'; color = '#2e7d32' }
                else if (opt === answered) { bg = '#ffebee'; border = '1px solid #e57373'; color = '#c62828' }
              }
              return (
                <button
                  key={opt}
                  onClick={() => onAnswer(opt)}
                  disabled={answered !== null}
                  style={{ padding: '14px 16px', border, borderRadius: 14, background: bg, fontSize: 15, color, textAlign: 'left', fontWeight: answered !== null && opt === q.answer ? 700 : 400 }}
                >
                  {opt}
                </button>
              )
            })}
          </div>

          {answered !== null && (
            <>
              <div style={{ padding: '12px 16px', borderRadius: 12, marginBottom: 16, fontSize: 14, fontWeight: 600, background: answered === q.answer ? '#e8f5e9' : '#ffebee', color: answered === q.answer ? '#2e7d32' : '#c62828' }}>
                {answered === q.answer
                  ? (lang === 'fr' ? '✓ Correct !' : '✓ Správne!')
                  : `✗ ${lang === 'fr' ? 'Réponse correcte :' : 'Správna odpoveď:'} ${q.answer}`}
              </div>
              <button
                onClick={onNext}
                style={{ width: '100%', padding: 14, border: 'none', borderRadius: 14, background: accent, color: '#fff', fontSize: 16, fontWeight: 700 }}
              >
                {lang === 'fr' ? 'Suivant →' : 'Ďalej →'}
              </button>
            </>
          )}
        </>
      )}
    </div>
  )
}
