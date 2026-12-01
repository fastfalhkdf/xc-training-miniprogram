<template>
  <view class="my-order-page">
    <!-- 订单状态选项卡 -->
    <view class="order-tabs">
      <view 
        class="tab-item" 
        :class="{ active: currentTab === index }" 
        v-for="(tab, index) in orderTabs" 
        :key="index"
        @click="switchTab(index)"
      >
        {{tab.name}}
      </view>
    </view>
    
    <!-- 加载中 -->
    <view class="loading-state" v-if="loading && orderList.length === 0">
      <text class="loading-text">加载中...</text>
    </view>

    <!-- 订单列表 -->
    <view class="order-list" v-if="orderList.length > 0">
      <view class="order-item" v-for="(order, index) in orderList" :key="order.orderId || index">
        <!-- 订单头部 -->
        <view class="order-header">
          <text class="order-id">订单号：{{order.orderId}}</text>
          <text class="order-status" :class="getStatusClass(order.status)">
            {{getStatusText(order.status)}}
          </text>
        </view>
        
        <!-- 订单商品列表 -->
        <view class="goods-list">
          <view class="goods-item" v-for="(goods, gIndex) in (order.details || [])" :key="gIndex">
            <image :src="getGoodsImage(goods)" class="goods-image"></image>
            <view class="goods-info">
              <text class="goods-name">{{goods.goodsName}}</text>
              <text class="goods-spec">规格：{{goods.specsName}}</text>
              <view class="price-quantity">
                <text class="price">￥{{goods.price}}</text>
                <text class="quantity">x{{goods.num}}</text>
              </view>
            </view>
          </view>
        </view>
        
        <!-- 订单总价 -->
        <view class="order-total">
          <text>共{{getTotalQuantity(order.details)}}件商品 合计：</text>
          <text class="total-price">￥{{order.price}}</text>
        </view>
        
        <!-- 订单操作按钮 -->
        <view class="order-actions">
          <button 
            v-if="order.status === '0'" 
            class="action-btn cancel-btn" 
            @click="cancelOrder(order.orderId)"
          >
            取消订单
          </button>
          <button 
            v-if="order.status === '1'" 
            class="action-btn confirm-btn" 
            @click="confirmOrder(order.orderId)"
          >
            确认收货
          </button>
        </view>
      </view>

      <!-- 底部状态 -->
      <view class="list-footer">
        <text v-if="loading && orderList.length > 0">加载中...</text>
        <text v-else-if="!hasMore && orderList.length > 0">没有更多了</text>
      </view>
    </view>
    
    <!-- 空状态 -->
    <view v-else-if="!loading" class="empty-state">
      <image src="/static/logo.png" class="empty-image"></image>
      <text class="empty-text">暂无订单</text>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad, onPullDownRefresh, onReachBottom } from '@dcloudio/uni-app'
import { getOrderListApi, cancelOrderApi, confirmOrderApi } from '../../api/order.js'

// 订单状态选项卡
const orderTabs = ref([
  { name: '全部', status: '' },
  { name: '待发货', status: '0' },
  { name: '已发货', status: '1' },
  { name: '已收货', status: '2' },
  { name: '已取消', status: '3' }
])

const currentTab = ref(0)
const orderList = ref([])
const loading = ref(false)
const currentPage = ref(1)
const pageSize = ref(20)
const hasMore = ref(true)

// 切换选项卡
const switchTab = (index) => {
  currentTab.value = index
  resetAndLoad()
}

const resetAndLoad = async () => {
  currentPage.value = 1
  hasMore.value = true
  orderList.value = []
  await loadOrderList({ append: false })
}

// 获取订单列表（支持分页）
const loadOrderList = async ({ append } = { append: false }) => {
  const openid = uni.getStorageSync('openId')
  if (!openid) {
    uni.showToast({
      title: '请先登录',
      icon: 'none'
    })
    return
  }
  
  if (loading.value) return
  if (append && !hasMore.value) return

  loading.value = true
  
  try {
    const params = {
      openid: openid,
      status: orderTabs.value[currentTab.value].status,
      currentPage: currentPage.value,
      pageSize: pageSize.value
    }
    
    const res = await getOrderListApi(params)
    if (res && res.code === 200) {
      const records = res?.data?.records || []
      if (append) {
        orderList.value = orderList.value.concat(records)
      } else {
        orderList.value = records
      }

      // 分页判断：返回条数小于 pageSize 即认为没有更多
      hasMore.value = records.length >= pageSize.value
      if (hasMore.value) {
        currentPage.value += 1
      }
    }
  } catch (error) {
    console.error('获取订单列表失败:', error)
    uni.showToast({
      title: '获取订单失败',
      icon: 'none'
    })
  } finally {
    loading.value = false
    uni.stopPullDownRefresh()
  }
}

// 获取状态文字
const getStatusText = (status) => {
  const statusMap = {
    '0': '待发货',
    '1': '已发货',
    '2': '已收货',
    '3': '已取消'
  }
  return statusMap[status] || '未知状态'
}

// 获取状态样式类
const getStatusClass = (status) => {
  const classMap = {
    '0': 'status-pending',
    '1': 'status-shipped',
    '2': 'status-received',
    '3': 'status-cancelled'
  }
  return classMap[status] || ''
}

// 计算商品总数量
const getTotalQuantity = (details) => {
  if (!details || !Array.isArray(details)) {
    return 0
  }
  return details.reduce((total, item) => total + (item.num || 0), 0)
}

const getGoodsImage = (goods) => {
  const img = goods?.goodsImage || ''
  if (!img) return '/static/logo.png'
  // 兼容多图逗号分隔
  return img.split(',')[0] || '/static/logo.png'
}

// 取消订单
const cancelOrder = async (orderId) => {
  uni.showModal({
    title: '确认取消',
    content: '确定要取消这个订单吗？',
    success: async (res) => {
      if (res.confirm) {
        try {
          const result = await cancelOrderApi({ orderId })
          if (result && result.code === 200) {
            uni.showToast({
              title: '取消成功',
              icon: 'success'
            })
            loadOrderList() // 刷新列表
          }
        } catch (error) {
          console.error('取消订单失败:', error)
          uni.showToast({
            title: '取消失败',
            icon: 'none'
          })
        }
      }
    }
  })
}

// 确认收货
const confirmOrder = async (orderId) => {
  uni.showModal({
    title: '确认收货',
    content: '确定已收到商品吗？',
    success: async (res) => {
      if (res.confirm) {
        try {
          const result = await confirmOrderApi({ orderId })
          if (result && result.code === 200) {
            uni.showToast({
              title: '确认收货成功',
              icon: 'success'
            })
            loadOrderList() // 刷新列表
          }
        } catch (error) {
          console.error('确认收货失败:', error)
          uni.showToast({
            title: '操作失败',
            icon: 'none'
          })
        }
      }
    }
  })
}

onLoad(() => {
  resetAndLoad()
})

onPullDownRefresh(() => {
  resetAndLoad()
})

onReachBottom(() => {
  loadOrderList({ append: true })
})
</script>

<style lang="scss">
.my-order-page {
  background-color: #f5f5f5;
  min-height: 100vh;
}

.order-tabs {
  display: flex;
  background-color: #fff;
  border-bottom: 1rpx solid #e5e5e5;
  
  .tab-item {
    flex: 1;
    text-align: center;
    padding: 30rpx 0;
    font-size: 28rpx;
    color: #666;
    position: relative;
    
    &.active {
      color: #f3af28;
      font-weight: bold;
      
      &::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 60rpx;
        height: 4rpx;
        background-color: #f3af28;
      }
    }
  }
}

.order-list {
  padding: 20rpx;
}

.loading-state {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 60rpx 0;
  color: #999;
  font-size: 26rpx;
}

.list-footer {
  padding: 20rpx 0 40rpx;
  text-align: center;
  color: #999;
  font-size: 24rpx;
}

.order-item {
  background-color: #fff;
  border-radius: 10rpx;
  margin-bottom: 20rpx;
  padding: 20rpx;
}

.order-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 20rpx;
  border-bottom: 1rpx solid #f0f0f0;
  
  .order-id {
    font-size: 26rpx;
    color: #666;
  }
  
  .order-status {
    font-size: 26rpx;
    font-weight: bold;
    
    &.status-pending {
      color: #f3af28;
    }
    
    &.status-shipped {
      color: #1890ff;
    }
    
    &.status-received {
      color: #52c41a;
    }
    
    &.status-cancelled {
      color: #999;
    }
  }
}

.goods-list {
  padding: 20rpx 0;
}

.goods-item {
  display: flex;
  margin-bottom: 20rpx;
  
  &:last-child {
    margin-bottom: 0;
  }
  
  .goods-image {
    width: 120rpx;
    height: 120rpx;
    border-radius: 8rpx;
    margin-right: 20rpx;
  }
  
  .goods-info {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    
    .goods-name {
      font-size: 28rpx;
      color: #333;
      margin-bottom: 10rpx;
    }
    
    .goods-spec {
      font-size: 24rpx;
      color: #666;
      margin-bottom: 10rpx;
    }
    
    .price-quantity {
      display: flex;
      justify-content: space-between;
      align-items: center;
      
      .price {
        font-size: 28rpx;
        color: #f44545;
        font-weight: bold;
      }
      
      .quantity {
        font-size: 24rpx;
        color: #666;
      }
    }
  }
}

.order-total {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 20rpx 0;
  border-top: 1rpx solid #f0f0f0;
  font-size: 26rpx;
  color: #666;
  
  .total-price {
    color: #f44545;
    font-weight: bold;
    font-size: 28rpx;
    margin-left: 10rpx;
  }
}

.order-actions {
  display: flex;
  justify-content: flex-end;
  gap: 20rpx;
  
  .action-btn {
    padding: 16rpx 32rpx;
    border-radius: 40rpx;
    font-size: 26rpx;
    border: 1rpx solid #ddd;
    background-color: #fff;
    
    &.cancel-btn {
      color: #666;
      border-color: #ddd;
    }
    
    &.confirm-btn {
      color: #f3af28;
      border-color: #f3af28;
    }
    
    &.delete-btn {
      color: #999;
      border-color: #ddd;
    }
  }
}

.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 60vh;
  
  .empty-image {
    width: 200rpx;
    height: 200rpx;
    opacity: 0.3;
    margin-bottom: 20rpx;
  }
  
  .empty-text {
    font-size: 28rpx;
    color: #999;
  }
}
</style>