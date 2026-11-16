import http from '../common/http.js'

// 获取商品评论列表
export const getCommentListApi = (parm) => {
  return http.get("/wxapi/comment/commentList", parm)
}

// 新增评论
export const addCommentApi = (parm) => {
  return http.post("/wxapi/comment/addComment", parm)
}