const Mock = require('mockjs')

const data = Mock.mock({
  'items|30': [{
    categoryId: '@increment',
    categoryName: '@ctitle(2, 4)',
    orderNum: '@integer(1, 100)'
  }]
})

module.exports = [
  // 获取分类列表
  {
    url: '/api/category/list',
    type: 'get',
    response: config => {
      const { currentPage = 1, pageSize = 10 } = config.query
      const items = data.items
      const total = items.length
      const start = (currentPage - 1) * pageSize
      const end = start + parseInt(pageSize)
      const records = items.slice(start, end)

      return {
        code: 200,
        message: 'success',
        data: {
          records: records,
          total: total,
          current: parseInt(currentPage),
          size: parseInt(pageSize),
          pages: Math.ceil(total / pageSize)
        }
      }
    }
  },

  // 新增分类
  {
    url: '/api/category',
    type: 'post',
    response: config => {
      const { categoryName, orderNum } = config.body
      
      // 生成新的分类ID
      const newId = Math.max(...data.items.map(item => item.categoryId)) + 1
      
      const newCategory = {
        categoryId: newId,
        categoryName: categoryName,
        orderNum: parseInt(orderNum)
      }
      
      // 添加到数组开头
      data.items.unshift(newCategory)

      return {
        code: 200,
        message: '新增成功',
        data: newCategory
      }
    }
  },

  // 编辑分类
  {
    url: '/api/category',
    type: 'put',
    response: config => {
      const { categoryId, categoryName, orderNum } = config.body
      
      // 找到对应的分类并更新
      const item = data.items.find(item => item.categoryId == categoryId)
      if (item) {
        item.categoryName = categoryName
        item.orderNum = orderNum
      }

      return {
        code: 200,
        message: '编辑成功',
        data: item
      }
    }
  },

  // 删除分类
  {
    url: '/api/category/.*',
    type: 'delete',
    response: config => {
      const url = config.url
      const categoryId = url.split('/').pop()
      
      // 从数组中删除对应的分类
      const index = data.items.findIndex(item => item.categoryId == categoryId)
      if (index > -1) {
        data.items.splice(index, 1)
      }

      return {
        code: 200,
        message: '删除成功',
        data: null
      }
    }
  }
]