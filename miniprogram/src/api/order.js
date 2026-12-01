import http from '../common/http.js'

// 下单API - 提交订单到后端服务
export const splaceOrderApi = (parm) => {
  return http.post("/wxapi/order/splaceOrder", parm)
}

// 获取订单列表
export const getOrderListApi = (parm) => {
  return http.get("/wxapi/order/getOrderList", parm)
}

// 取消订单
export const cancelOrderApi = (parm) => {
  return http.post("/wxapi/order/cancelOrder", parm)
}

// 确认收货
export const confirmOrderApi = (parm) => {
  return http.post("/wxapi/order/confirmOrder", parm)
}

// 删除订单（后端接口文档02.md 未提供该接口，先注释避免误用）
// export const deleteOrderApi = (parm) => {
//   return http.post("/wxapi/order/deleteOrder", parm)
// }

// 注意：以下接口需要后端支持微信支付功能时才能使用
// 创建待支付订单（需要后端实现）
export const createOrderApi = (parm) => {
  return http.post("/wxapi/order/createOrder", parm)
}

// 更新订单支付状态（需要后端实现）
export const updateOrderPaidApi = (parm) => {
  return http.post("/wxapi/order/updateOrderPaid", parm)
}