<template>
  <view class="confirm-page">
    <!-- 地址选择区域 -->
    <view class="address" @click="toAddress()" :class="{ 'no-address': !userAddress.userName || userAddress.userName === '请添加收货地址' }">
      <view v-if="userAddress.userName && userAddress.userName !== '请添加收货地址'">
        <view class="info">
          <view class="name">
            {{userAddress.userName}}
          </view>
          <view class="phone">
            {{userAddress.phone}}
          </view>
        </view>
        <view>
          {{userAddress.address}}
        </view>
      </view>
      <view v-else class="no-address-content">
        <view class="no-address-text">请选择收货地址</view>
        <view class="no-address-hint">点击添加收货地址</view>
      </view>
      <up-icon name="arrow-right" color="#c8c9cc"></up-icon>
    </view>
    
    <!-- 商品列表区域 -->
    <view style="padding-bottom: 60rpx;margin-top: 10px;" v-if="orders.length > 0">
      <view class="goods-detail" v-for="(item, index) in orders" :key="index">
        <view class="detail-left">
          <view class="goods-left">
            <image :src="item.goodsImage || '/static/logo.png'" style="width: 150rpx;height: 140rpx;margin-left: 10px;"></image>
          </view>
          <view class="size">
            <text style="font-size: 25rpx;">名称：{{item.goodsName}}</text>
            <text style="font-size: 25rpx;">规格：{{item.specsName}}</text>
            <text class="goods-price">￥{{item.price}}/{{item.goodsUnit}}</text>
          </view>
        </view>
        <view class="detail-right">
          <text class="num">x{{item.num}}</text>
        </view>
      </view>
    </view>
    
    <!-- 空订单提示 -->
    <view v-else class="empty-order">
      <text>订单为空</text>
    </view>
    
    <!-- 底部结算区域 -->
    <view class="end" v-if="orders.length > 0">
      <view class="end-left">
        <view>
          总计：<text style="color: #f00;font-weight: bold;">￥ {{totalPrice}}</text>
        </view>
      </view>
      <view class="end-right" @click="commitBtn">
        提交订单({{totalNum}})
      </view>
    </view>
  </view>
</template>

<script setup>
import { orderStore } from '../../store/order.js'
import { carStore } from '../../store/car.js'
import { computed, ref } from 'vue'
import { onLoad, onShow } from '@dcloudio/uni-app'
import { splaceOrderApi } from '../../api/order.js'
import { getDefaultAddressApi } from '../../api/address.js'

const oStore = orderStore()
const cStore = carStore()

// 来源标识：购物车结算 or 立即购买
const orderSource = ref('cart') // 'cart' | 'buy'

// 用户地址数据
const userAddress = ref({
  userName: '',
  phone: '',
  address: ''
})

// 获取用户默认地址
const loadDefaultAddress = async () => {
  const openid = uni.getStorageSync('openId')
  if (!openid) {
    return
  }
  
  try {
    const res = await getDefaultAddressApi({ openid })
    if (res && res.code === 200 && res.data) {
      userAddress.value = {
        userName: res.data.userName || '',
        phone: res.data.phone || '',
        address: res.data.address || ''
      }
    } else {
      // 如果没有默认地址，使用提示信息
      userAddress.value = {
        userName: '请添加收货地址',
        phone: '',
        address: '点击选择收货地址'
      }
    }
  } catch (error) {
    console.error('获取默认地址失败:', error)
    // 使用提示信息
    userAddress.value = {
      userName: '请添加收货地址',
      phone: '',
      address: '点击选择收货地址'
    }
  }
}

onLoad((options) => {
  // 可以通过路由参数判断来源
  if (options && options.source === 'buy') {
    orderSource.value = 'buy'
  }
  
  // 加载默认地址
  loadDefaultAddress()
})

onShow(() => {
  // 页面显示时重新加载地址，以防从地址管理页面返回时地址有变化
  const selectedAddress = uni.getStorageSync('selectedAddress')
  if (selectedAddress) {
    // 如果有选中的地址，使用它
    userAddress.value = selectedAddress
    // 清除存储的地址信息
    uni.removeStorageSync('selectedAddress')
  } else {
    // 否则加载默认地址
    loadDefaultAddress()
  }
})

// 获取订单列表
const orders = computed(() => {
  return oStore.orderList  // 返回订单列表
})

// 计算商品的总价
const totalPrice = computed(() => {
  let totalPrice = 0;
  oStore.orderList.map(item => {
    // 如果商品被选中（flag为true），则累加价格（数量 * 单价）
    if(item.flag) {
      totalPrice += item.num * item.price
    }
  })
  return totalPrice.toFixed(2);
})

// 计算商品的总数量
const totalNum = computed(() => {
  let totalNum = 0;
  oStore.orderList.map(item => {
    // 如果商品被选中（flag为true），则累加数量
    if(item.flag) {
      totalNum += item.num
    }
  })
  return totalNum;
})

// 跳转到地址管理页面
const toAddress = () => {
  uni.navigateTo({
    url: '../myAddress/myAddress?from=confirm'
  })
}

// 提交订单
const commitBtn = async () => {
  const openid = uni.getStorageSync('openId')
  if (!openid) {
    uni.showToast({
      title: '请先登录',
      icon: 'none'
    })
    return
  }
  
  if (orders.value.length === 0) {
    uni.showToast({
      title: '订单为空',
      icon: 'none'
    })
    return
  }
  
  // 检查是否有收货地址
  if (!userAddress.value.userName || !userAddress.value.phone || !userAddress.value.address) {
    uni.showToast({
      title: '请先选择收货地址',
      icon: 'none'
    })
    return
  }
  
  try {
    // 构建订单数据结构
    let commitParm = {
      openid: openid,
      userName: userAddress.value.userName,
      phone: userAddress.value.phone,
      address: userAddress.value.address,
      price: totalPrice.value,
      details: oStore.orderList
    };
    
    // 调用API提交订单
    let res = await splaceOrderApi(commitParm)
    
    // 处理响应结果
    if (res && res.code == 200) {
      // 成功处理
      
      // 如果是从购物车来的，需要从购物车中移除已购买的商品
      if (orderSource.value === 'cart') {
        // 从购物车中移除已购买的商品
        orders.value.forEach(orderItem => {
          const index = cStore.carList.findIndex(carItem => 
            carItem.goodsId === orderItem.goodsId && 
            carItem.specsName === orderItem.specsName
          )
          if (index !== -1) {
            cStore.carList.splice(index, 1)
          }
        })
      }
      
      // 清空订单数据
      oStore.orderList = [];

      // 显示成功提示
      uni.showToast({
        title: '订单提交成功',
        icon: 'success'
      });

      // 延迟返回上一页
      setTimeout(() => {
        uni.navigateBack();
      }, 1500);
    } else {
      uni.showToast({
        title: res.msg || '订单提交失败',
        icon: 'none'
      })
    }
  } catch (error) {
    console.error('提交订单失败:', error)
    uni.showToast({
      title: '网络错误，请重试',
      icon: 'none'
    })
  }
}
</script>

<style lang="scss">
.confirm-page {
  background-color: #f5f5f5;
  min-height: 100vh;
  padding-bottom: 100rpx;
}

.address {
  display: flex;                    /** 使用弹性布局 */
  justify-content: space-between;   /** 主轴两端对齐 */
  background-color: #fff;           /** 背景色白色 */
  padding: 10px 20px;              /** 内边距 */
  
  &.no-address {
    border: 2rpx dashed #f3af28;
    background-color: #fef7e6;
  }

  .info {
    display: flex;                  /** 使用弹性布局 */

    .name {
      font-size: 15px;             /** 字体大小15px */
      font-weight: 600;            /** 粗体 */
    }

    .phone {
      margin-left: 10px;           /** 左外边距10px */
    }
  }
  
  .no-address-content {
    .no-address-text {
      font-size: 16px;
      color: #f3af28;
      font-weight: bold;
      margin-bottom: 5px;
    }
    
    .no-address-hint {
      font-size: 12px;
      color: #999;
    }
  }
}

.goods-detail {
  display: flex;                        /** 使用弹性布局 */
  padding: 30rpx 15rpx 30rpx 30rpx;    /** 内边距 */
  background-color: #fff;               /** 背景色白色 */
  justify-content: space-between;       /** 主轴两端对齐 */
  border-bottom: 5rpx solid #f1f1f1;    /** 底边框 */
  align-items: center;                  /** 垂直居中对齐 */

  .detail-left {
    display: flex;                      /** 使用弹性布局 */

    .goods-left {
      display: flex;                    /** 使用弹性布局 */
      align-items: center;              /** 垂直居中对齐 */
    }

    .size {
      display: flex;                    /** 使用弹性布局 */
      flex-direction: column;           /** 垂直排列 */
      justify-content: space-around;    /** 交叉轴均匀分布 */
      margin-left: 30rpx;               /** 左外边距 */

      .goods-price {
        font-size: 25rpx;              /** 字体大小25rpx */
        color: #f44545;                /** 红色字体 */
      }
    }
  }

  .detail-right {
    text {
      width: 50rpx;                    /** 宽度50rpx */
      line-height: 50rpx;              /** 行高50rpx */
      text-align: center;              /** 文本居中 */
      display: inline-block;           /** 行内块元素 */
      background: #f7f7f7;             /** 背景色浅灰 */
      margin-right: 10rpx;             /** 右外边距10rpx */
    }

    .num {
      font-size: 25rpx;                /** 字体大小25rpx */
    }
  }
}

.end {
  width: 100%;                         /** 宽度100% */
  height: 90rpx;                       /** 高度90rpx */
  background-color: #fff;              /** 背景色白色 */
  position: fixed;                     /** 固定定位 */
  bottom: 0;                           /** 距离底部0 */
  left: 0;                             /** 距离左边0 */
  display: flex;                       /** 使用弹性布局 */
  align-items: center;                 /** 垂直居中对齐 */

  .end-left {
    width: 70%;                        /** 宽度70% */
    display: flex;                     /** 使用弹性布局 */
    justify-content: space-between;    /** 主轴两端对齐 */
    padding: 0 30rpx;                 /** 内边距 */
  }

  .end-right {
    width: 30%;                        /** 宽度30% */
    line-height: 90rpx;                /** 行高90rpx */
    background: #f3af28;               /** 橙色背景 */
    text-align: center;                /** 文本居中 */
    color: #fff;                       /** 白色字体 */
  }
}

.empty-order {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 60vh;
  color: #999;
  font-size: 28rpx;
}
</style>