import {  defineStore } from 'pinia'; 
import http from '../common/http.js'

export const userStore = defineStore('userStore', {  
    // 定义状态
    state: () => ({    
        count: 0,
		avatarUrl:'',
		nickName:''
    }),  
    // 定义操作方法
    actions: {
		setAvatarUrl(avatarUrl){
			this.avatarUrl = http.baseUrl + avatarUrl;
		},
        increment(){
			this.count++
		} ,
		decrement(){
			this.count--
		}
    },
    // 计算属性（可选）
    getters: {
        doubleCount: (state) => state.count * 2
    }
});