import http from '../common/http.js'

// 获取用户地址列表
export const getAddressListApi = (parm) => {
  return http.get("/wxapi/address/list", parm)
}

// 获取默认地址
export const getDefaultAddressApi = (parm) => {
  return http.get("/wxapi/address/getAddress", parm)
}

// 新增地址
export const addAddressApi = (parm) => {
  return http.post("/wxapi/address", parm)
}

// 修改地址
export const updateAddressApi = (parm) => {
  return http.put("/wxapi/address", parm)
}

// 删除地址（注意：后端文档中没有删除地址接口，这里预留）
export const deleteAddressApi = (parm) => {
  return http.delete("/wxapi/address/" + parm.id)
}