import { defineStore } from 'pinia'

export const carStore = defineStore('car', {
  // state: 定义状态
  state: () => ({
    carList: []
  }),

  // getters: 计算属性
  getters: {
    // 获取购物车商品总数量
    carCount: (state) => {
      return state.carList.reduce((total, item) => total + item.num, 0)
    }
  },

  // actions: 定义方法
  actions: {
	// 添加到购物车
    addCar(goods) {
	   // 查找购物车中是否已存在相同商品（相同的goodsId和specsName）
      let index = this.carList.findIndex(item => 
        item.goodsId == goods.goodsId && item.specsName == goods.specsName
      )
      
      if (index != -1) {
		// 如果已存在，则增加数量
        this.carList[index].num += goods.num
      } else {
		// 如果不存在，则添加新商品
        this.carList.push(goods)
      }
    },
    
	// 移除购物车商品
	
	// 清空购物车
	
	// 更新商品数量
  }
})