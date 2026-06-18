-- ============================================================
-- SCHEMA
-- ============================================================

CREATE TABLE lessons (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  language     text NOT NULL CHECK (language IN ('fr', 'en')),
  key          text NOT NULL,
  title        text NOT NULL,
  icon         text NOT NULL DEFAULT '📚',
  order_index  int  NOT NULL DEFAULT 0,
  created_at   timestamptz DEFAULT now()
);

CREATE TABLE words (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  lesson_id      uuid NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  word           text NOT NULL,
  pronunciation  text,
  translation_sk text NOT NULL,
  example        text,
  order_index    int  NOT NULL DEFAULT 0,
  created_at     timestamptz DEFAULT now()
);

CREATE TABLE progress (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  device_id  text NOT NULL,
  word_id    uuid NOT NULL REFERENCES words(id) ON DELETE CASCADE,
  correct    int  NOT NULL DEFAULT 0,
  incorrect  int  NOT NULL DEFAULT 0,
  updated_at timestamptz DEFAULT now(),
  UNIQUE (device_id, word_id)
);

CREATE INDEX idx_lessons_language ON lessons(language);
CREATE INDEX idx_words_lesson_id  ON words(lesson_id);
CREATE INDEX idx_progress_device  ON progress(device_id);

-- ============================================================
-- RLS (Row Level Security)
-- ============================================================

ALTER TABLE lessons  ENABLE ROW LEVEL SECURITY;
ALTER TABLE words    ENABLE ROW LEVEL SECURITY;
ALTER TABLE progress ENABLE ROW LEVEL SECURITY;

-- Public read for lessons and words
CREATE POLICY "Public can read lessons" ON lessons FOR SELECT USING (true);
CREATE POLICY "Public can read words"   ON words   FOR SELECT USING (true);

-- Progress: anyone can read/write their own device_id
CREATE POLICY "Public can read progress"  ON progress FOR SELECT USING (true);
CREATE POLICY "Public can insert progress" ON progress FOR INSERT WITH CHECK (true);
CREATE POLICY "Public can update progress" ON progress FOR UPDATE USING (true);

-- ============================================================
-- FUNCTION: upsert_progress
-- ============================================================

CREATE OR REPLACE FUNCTION upsert_progress(
  p_device_id text,
  p_word_id   uuid,
  p_correct   int,
  p_incorrect int
) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  INSERT INTO progress (device_id, word_id, correct, incorrect, updated_at)
  VALUES (p_device_id, p_word_id, p_correct, p_incorrect, now())
  ON CONFLICT (device_id, word_id)
  DO UPDATE SET
    correct   = progress.correct   + EXCLUDED.correct,
    incorrect = progress.incorrect + EXCLUDED.incorrect,
    updated_at = now();
END;
$$;
