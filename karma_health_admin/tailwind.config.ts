import type { Config } from 'tailwindcss'

const config: Config = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}', // Added for new app directory structure
  ],
  prefix: '',
  theme: {
    extend: {
      colors: {
        primary: '#043b2b',
        accent: '#d4af37',
        background: '#fdfbf7',
        muted: {
          foreground: 'hsl(var(--muted-foreground))',
          DEFAULT: 'hsl(var(--muted))',
        },
        accent_hover: '#b08d2d', // Added for hover effect
        primary_hover: '#032e23', // Added for hover effect
      },
      // Ensure shadcn/ui theme variables are correctly mapped or extended
      // This part might need manual adjustment based on shadcn/ui's actual structure.
      // For now, assuming direct mapping where possible.
    },
  },
  plugins: ['tailwindcss/nesting'],
}
export default config
