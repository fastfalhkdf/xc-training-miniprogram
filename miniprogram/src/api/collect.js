import http from '../common/http.js'

// 添加收藏
export const addCollectApi = (parm) => {
  return http.post("/wxapi/collect/addCollect", parm)
}

// 取消收藏
export const cancelCollectApi = (parm) => {
  return http.post("/wxapi/collect/cancelCollect", parm)
}

// 查询是否收藏
export const hasCollectApi = (parm) => {
  return http.get("/wxapi/collect/hasCollect", parm)
}

// 收藏列表
export const getCollectListApi = (parm) => {
  return http.get("/wxapi/collect/list", parm)
}