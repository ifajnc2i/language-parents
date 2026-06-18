import type { Metadata } from 'next'
import './globals.css'

export const metadata: Metadata = {
  title: 'Učíme sa jazyky 🇫🇷🇬🇧',
  description: 'Application pour apprendre le français et l\'anglais en slovaque',
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="sk">
      <body>{children}</body>
    </html>
  )
}
