import { createClient } from '@supabase/supabase-js'

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!
const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!

export const supabase = createClient(supabaseUrl, supabaseKey)

export interface Lesson {
  id: string
  language: 'fr' | 'en'
  key: string
  title: string
  icon: string
  order_index: number
}

export interface Word {
  id: string
  lesson_id: string
  word: string
  pronunciation: string | null
  translation_sk: string
  example: string | null
  order_index: number
}

export interface Progress {
  id: string
  device_id: string
  word_id: string
  correct: number
  incorrect: number
}
