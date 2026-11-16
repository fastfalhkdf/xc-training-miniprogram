import request from '@/utils/request.js'

export function getCategoryList(params) {
  return request({
    url: '/api/category/list',
    method: 'get',
    params
  })
}

export function addCategory(categoryData) {
  return request({
    url: '/api/category',
    method: 'post',
    data: categoryData
  })
}

export function editCategory(categoryData) {
  return request({
    url: '/api/category',
    method: 'put',
    data: categoryData
  })
}

export function deleteCategory(categoryId) {
  return request({
    url: `/api/category/${categoryId}`,
    method: 'delete'
  })
}