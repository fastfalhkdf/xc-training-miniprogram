import http from '../common/http.js'    // HTTP请求封装
import { userStore } from '../store/user.js';

// 获取code
export const getCode = () => {
  console.log('getCode');
  const promise = new Promise((resolve, reject) => {
    uni.login({
      provider: 'weixin',              // 指定使用微信登录
      success: (res) => {             // 成功回调
        if (res && res.code) {
          resolve(res.code)            // 成功时resolve code
        } else {
          reject(res)                  // 失败时reject
        }
      }
    })
  })
  return promise;
}

// 发送code到后端服务获取openid
export const wxLoginApi = (code) => {
	return http.post("/wxapi/user/wxlogin",{code:code})
}

//根据openid查询用户
export const getUserInfoApi = (parm) => {
  return http.get("/wxapi/wxUser/getUserInfo", parm)
}

export const uploadImageApi = (parm)=>{
    return http.upload(parm);
}

//登录代码
export const userLogin = async () => {
	//获取store实例
	const uStore = userStore()
	
	// 获取code
	const code = await getCode()
	console.log("code======>",code)
	// 发送code到后端服务获取openid
	const loginRes = await wxLoginApi(code)
	const openId = loginRes.data.openId
	uni.setStorageSync("openId",openId)
	console.log('openId======>',openId)
	//根据openid查询用户
	const userRes = await getUserInfoApi(openId)
	console.log("userinfo=====>",userRes)	
	if(userRes.data){
		if(userRes.data.avatarUrl){
			uni.setStorageSync('avatarUrl',userRes.data.avatarUrl)
			uStore.avatarUrl = userRes.data.avatarUrl
		}
		if(userRes.data.nickName){
			uni.setStorageSync('nickName',userRes.data.nickName)
			uStore.nickName = userRes.data.nickName
		}
	}
}

//头像昵称更新
export const saveOrUpdateApi = (parm)=>{
    return http.post("/wxapi/wxUser/saveOrUpdate",parm)
}