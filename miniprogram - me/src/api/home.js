import http from '../common/http.js'

export const getSwipperListApi = () => {
  // 获取轮播图数据的API调用
  return http.get("/api/home/getSwipperList", {})
}

export const getHotListApi = () => {
  // 获取热门商品列表的API调用
  return http.get("/api/home/getHotList", {})
}