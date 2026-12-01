import {
	createSSRApp
} from "vue";
import App from "./App.vue";
import {createPinia} from 'pinia';  //1.导入pinia创建函数

import uViewPlus from 'uview-plus'
 

export function createApp() {
	const app = createSSRApp(App);	
	const pinia = createPinia()
	app.use(uViewPlus) //2.获取pinia实例
	app.use(pinia);	// 3.将Pinia实例挂载到应用上
	return {
		app,
		pinia,  // 4.返回实例
	};
}
