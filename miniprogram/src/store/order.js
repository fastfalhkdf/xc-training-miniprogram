import { defineStore } from 'pinia';

export const orderStore = defineStore('orderStore', {
    state: () => ({
        // 存储订单数据
        orderList: []
    }),
    actions: {
        // 单条数据加入订单
        addOrder(carData) {
            this.orderList.push(carData);
        },
        // 多条数据加入订单
        addOrderList(list) {
            this.orderList = []
            list.forEach(goods => {
                this.orderList.push(goods);
            })
        }
    },
});