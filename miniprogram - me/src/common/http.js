import { date, url } from "uview-plus/libs/function/test";

const baseUrl = "http://localhost:8081";

const http = (options = {}) => {
	return new Promise((resolve, reject) => {
		uni.request({
			url: baseUrl + options.url || '',
			method: options.type || 'GET',
			data: options.data || {},
			header: options.header || {},
		}).then(res => {
			// console.log(res);
			resolve(res.data)
		}).catch(err => {
			reject(err)
		})
	})
};
const get = (url, data, options = {}) => {
	options.type = 'get';
	options.data = data;
	options.url = url;
	return http(options)
}
const post = (url, data, options = {}) => {
	options.type = 'post';
	options.data = data;
	options.url = url;
	return http(options)
}
const put = (url, data, options = {}) => {
	options.type = 'put';
	options.data = data;
	options.url = url;
	return http(options)
}

const del = (url, data, options = {}) => {
	options.type = 'delete';
	options.data = data;
	options.url = url;
	return http(options)
}


const upload = (parm) => {
    return new Promise((resolve, reject) => {
        uni.uploadFile({
            url: baseUrl + parm.url,           // 上传地址
            filePath: parm.filePath,          // 文件路径（即微信返回的临时头像路径）
            name: 'file',                     // 文件对应的 key
            formData: {
                openid: uni.getStorageSync('openId')  // 附加的表单数据（注意之前获取到openid一定要存储到本地）
            },
            success: (res) => {
                resolve(res.data)             // 上传成功时返回响应数据
            },
            fail: (err) => {
                reject(err)                   // 上传失败时返回错误
            }
        })
    })
}

export default {
	get,
	post,
	put,
	del,
	upload,
	baseUrl
}