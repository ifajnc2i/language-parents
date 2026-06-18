# Language App — Français & English pour parents 🇫🇷🇬🇧

Application mobile pour apprendre le français et l'anglais (interface en slovaque).
Fonctionne sur iPhone, Android, PC — dans n'importe quel navigateur.

---

## Déploiement — 3 étapes

### 1. Supabase (base de données)

1. Va sur [supabase.com](https://supabase.com) → **Start your project** → crée un compte gratuit
2. Clique **New project** → donne un nom (ex: `language-app`) → choisit un mot de passe → **Create project**
3. Dans le menu gauche : **SQL Editor**
4. Colle le contenu de `supabase/schema.sql` → clique **Run**
5. Colle le contenu de `supabase/seed.sql` → clique **Run**
6. Dans **Settings → API** : copie l'**URL** et la clé **anon public**

### 2. Vercel (hébergement)

1. Va sur [vercel.com](https://vercel.com) → **Sign up** avec GitHub (crée un compte GitHub si besoin)
2. Fork ou upload ce projet sur GitHub
3. Sur Vercel : **Add New Project** → importe le repo
4. Dans **Environment Variables**, ajoute :
   - `NEXT_PUBLIC_SUPABASE_URL` = ton URL Supabase
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` = ta clé anon
5. Clique **Deploy** → en 2 minutes tu as une URL comme `https://language-app-xxx.vercel.app`

### 3. Partager avec tes parents

Envoie leur l'URL par WhatsApp. Ils l'ouvrent dans Safari (iPhone) ou Chrome — c'est tout !

---

## Développement local

```bash
# 1. Copie le fichier d'environnement
cp .env.local.example .env.local
# Édite .env.local avec tes clés Supabase

# 2. Installe les dépendances
npm install

# 3. Lance le serveur de dev
npm run dev
# → http://localhost:3000
```

---

## Ajouter du vocabulaire

Dans Supabase → **Table Editor** :
- **lessons** : ajouter une leçon (language = 'fr' ou 'en')
- **words** : ajouter des mots liés à la leçon

Pas besoin de re-déployer — les données sont chargées en temps réel.

---

## Structure du projet

```
language-app/
├── app/
│   ├── layout.tsx      ← head HTML, metadata
│   ├── page.tsx        ← toute l'interface
│   └── globals.css     ← styles globaux
├── lib/
│   └── supabase.ts     ← client Supabase + types
├── supabase/
│   ├── schema.sql      ← tables + RLS + fonction
│   └── seed.sql        ← toutes les données (FR + EN)
├── .env.local.example
├── next.config.js
├── package.json
└── README.md
```
