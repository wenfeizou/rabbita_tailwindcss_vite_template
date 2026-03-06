import { defineConfig } from 'vite'
import rabbita from '@rabbita/vite'
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  plugins: [
    rabbita(),
    tailwindcss(),
  ],
})

