import { defineConfig } from 'vite'
import uni from '@dcloudio/vite-plugin-uni'
// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    uni(),
  ],
  css: {
      preprocessorOptions: {
        scss: {
          // 强制在每个组件中注入主题变量
          additionalData: `@import "uview-plus/theme.scss";`,
        }
      }
    }
})
