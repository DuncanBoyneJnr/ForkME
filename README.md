# Portfolio Site Template

A modern, full-featured personal portfolio and blog built with **SvelteKit**, **Tailwind CSS**, and **Supabase**.

## Features

- **Blog** with markdown support, tags, and category filtering
- **Events** page with upcoming/past event tracking
- **Talks** with linked event history
- **Videos** with YouTube embed support
- **Reading List** with status tracking, ratings, and reviews
- **Anime List** with status tracking, ratings, and reviews
- **Gaming Achievements** dashboard with rank tracking
- **Community** page template for your projects
- **Contact Form** via Formspree
- **Dark/Light Mode** with system preference detection
- **Fully Responsive** mobile-first design
- **GitHub Pages** deployment with GitHub Actions
- **Accessibility** features (skip links, ARIA labels, focus management)

## Tech Stack

- [SvelteKit](https://kit.svelte.dev/) - Full-stack framework
- [Tailwind CSS](https://tailwindcss.com/) - Utility-first styling
- [Supabase](https://supabase.com/) - Backend & database
- [Lucide Icons](https://lucide.dev/) - Icon library
- [Marked](https://marked.js.org/) - Markdown rendering

## Getting Started

### 1. Clone the repo

```bash
git clone <your-repo-url>
cd <your-repo-name>
npm install
```

### 2. Set up Supabase

1. Create a free project at [supabase.com](https://supabase.com)
2. Go to **SQL Editor** and run the contents of `sql/schema.sql`
3. Copy your project URL and anon key from **Settings > API**

### 3. Configure environment

```bash
cp .env.example .env
```

Edit `.env` with your Supabase credentials:

```
VITE_SUPABASE_URL=https://your-project-id.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key-here
```

### 4. Run locally

```bash
npm run dev
```

Visit `http://localhost:5173`

## Personalisation

Search for `TODO:` comments throughout the codebase to find all the places you need to customise:

- **Hero section** (`src/lib/components/Hero.svelte`) - Name, title, social links
- **Footer** (`src/lib/components/Footer.svelte`) - Name, title, social links, email
- **Header** (`src/lib/components/Header.svelte`) - Navigation items
- **Layout** (`src/routes/+layout.svelte`) - Site title, analytics
- **About page** (`src/routes/about/+page.svelte`) - Bio, skills, highlights
- **Contact page** (`src/routes/contact/+page.svelte`) - Email, location, Formspree ID, social links
- **Blog filters** (`src/routes/blog/+page.svelte`) - Category tags
- **Community page** (`src/routes/community/+page.svelte`) - Your community project
- **Static assets** (`static/`) - Add your `profile.jpg` and `favicon.png`

### Theming

Edit the CSS variables in `src/app.css` to change the colour scheme:

```css
:root {
  --color-accent: #F2C811;  /* Your primary accent colour */
  --color-accent2: #D6AE00; /* Your secondary accent colour */
  /* ... other colours */
}
```

## Deployment

### GitHub Pages (included)

1. Push to the `main` branch
2. Go to **Settings > Pages** and set source to "GitHub Actions"
3. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` as repository secrets
4. The site will auto-deploy on push

### Custom Domain

Add a `CNAME` file to `static/` with your domain name.

## Pages You Can Remove

Not everything will be relevant to you. Feel free to delete any page routes you don't need:

- `/anime` - Anime tracking
- `/gaming` - Gaming achievements
- `/reading` - Book tracking
- `/talks` - Speaking engagements
- `/videos` - YouTube videos
- `/community` - Community projects

Just delete the route folder and remove the nav item from `Header.svelte`.

## License

MIT - Use it however you like!
