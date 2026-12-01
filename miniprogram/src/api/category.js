import http from '../common/http.js'

// 获取分类及其商品列表（小程序端）
export const getCategoryListApi = () => {
  return http.get("/wxapi/category/getCategoryList", {})
}

