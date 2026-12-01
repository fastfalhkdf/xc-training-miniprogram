<template>
  <view>
    <!-- 购物车商品列表 -->
    <!-- v-if：只有当购物车中有商品时才显示 -->
    <view style="padding-bottom: 60rpx;" v-if="goods.length > 0">
      <!-- v-for：遍历购物车中的商品 -->
      <view class="goods-detail" v-for="(item, index) in goods" :key="index">
        <view class="detail-left">
          <view class="goods-left">
            <checkbox-group @change="selected($event, item)">
              <label>
                <!-- 是否选中 -->
                <checkbox :checked="item.flag" />
              </label>
            </checkbox-group>
            <!-- 商品图片 -->
            <image 
              :src="item.goodsImage || '/static/logo.png'" 
              style="width: 150rpx;height: 140rpx;margin-left: 10px;"
              @error="handleImageError"
              mode="aspectFill">
            </image>
          </view>
          <view class="size">
            <!-- 商品名称 -->
            <text style="font-size: 25rpx;">名称：{{item.goodsName}}</text>
            <!-- 商品规格 -->
            <text style="font-size: 25rpx;">规格：{{item.specsName}}</text>
            <!-- 商品价格 -->
            <text class="goods-price">￥{{item.price}}/{{item.goodsUnit}}</text>
          </view>
        </view>
        <view class="detail-right">
          <text class="subtract" @click="reduce(item)">-</text>
          <!-- 商品数量 -->
          <text class="num">{{item.num}}</text>
          <text class="add" @click="add(item)">+</text>
        </view>
      </view>
    </view>
    
    <!-- 购物车为空时的提示 -->
    <view v-else class="empty-cart">
      <image src="/static/logo.png" style="width: 200rpx; height: 200rpx; opacity: 0.3;"></image>
      <text style="color: #999; margin-top: 20rpx;">购物车空空如也</text>
    </view>
    
    <!-- 底部结算区域 -->
    <view class="end" v-if="goods.length > 0">
      <view class="end-left">
        <checkbox-group @change="selectAlls()">
          <label>
            <checkbox :checked="allcheck" />全选
          </label>
        </checkbox-group>
        <view>
          总计：<text style="color: #f00;font-weight: bold;">￥ {{totalPrice}}</text>
        </view>
      </view>
      <view class="end-right" @click="confirm()">
        结算({{totalNum}})
      </view>
    </view>
  </view>
</template>

<script setup>
import { carStore } from '../../store/car.js'
import { orderStore } from '../../store/order.js'
import { computed, ref } from 'vue'

// 获取购物车 store 实例
const store = carStore()
const oStore = orderStore()

// 获取购物车列表
const goods = computed(() => {
    console.log('购物车数据:', store.carList)  // 添加调试信息
    return store.carList  // 返回购物车列表
})

// 全选/取消全选
const allcheck = ref(true)  // 是否全选

// 计算总数量
const totalNum = computed(() => {
    let totalNum = 0;
    store.carList.map(item => {
        item.flag ? totalNum += item.num : totalNum += 0;  // 只计算选中的商品
    })
    return totalNum;
})

// 计算总价格
const totalPrice = computed(() => {
    let totalPrice = 0;
    store.carList.map(item => {
        item.flag ? totalPrice += item.num * item.price : totalPrice += 0;  // 只计算选中的商品总价
    })
    return totalPrice.toFixed(2);  // 保留两位小数
})

// 减少商品数量
const reduce = (item) => {
  if (item.num > 1) {
    // 如果数量大于1，直接减少
    item.num -= 1;
  } else if (item.num == 1) {
    // 如果数量等于1，弹出确认框询问是否删除
    uni.showModal({
      title: '提示',
      content: '是否从购物车中删除该商品？',
      success: (res) => {
        if (res.confirm) {
          // 从购物车列表中删除该商品
          const index = store.carList.findIndex(dom => 
            dom.goodsId == item.goodsId && dom.specsName == item.specsName
          )
          if (index !== -1) {
            store.carList.splice(index, 1)
          }
        }
      }
    })
  }
}

// 增加商品数量
const add = (item) => {
    // 可以添加数量上限检查
    if (item.num < 99) {  // 假设最大数量为99
        item.num++;
    } else {
        uni.showToast({
            title: '已达最大购买数量',
            icon: 'none'
        })
    }
}

// 全选/取消全选
const selectAlls = () => {
    if (allcheck.value) {
        // 如果当前是全选状态（复选框被选中），则取消全选
        allcheck.value = false;  // 更新全选状态为未选中
        store.carList.forEach(item => {
            item.flag = false;  // 将购物车中所有商品的选中状态设为false
        })
    } else {
        // 如果当前不是全选状态（复选框未被选中），则全选
        allcheck.value = true;  // 更新全选状态为选中
        store.carList.forEach(item => {
            item.flag = true;   // 将购物车中所有商品的选中状态设为true
        })
    }
}

// 单个商品选择/取消选择
const selected = (e, item) => {
    // 切换商品的选中状态
    item.flag = !item.flag

    // 更新全选状态
    const selectedItems = store.carList.filter(item => item.flag)
    if (selectedItems.length === store.carList.length && store.carList.length > 0) {
        allcheck.value = true;  // 如果所有商品都被选中，则全选
    } else {
        allcheck.value = false; // 否则取消全选
    }
}

// 跳转到确认订单页面
const confirm = () => {
  // 检查是否有选中的商品
  const selectedGoods = store.carList.filter(item => item.flag)
  
  if (selectedGoods.length === 0) {
    // 如果没有选中任何商品，提示用户
    uni.showToast({
      title: '请选择要结算的商品',
      icon: 'none'
    })
    return
  }
  
  // 将选中的商品添加到订单store中
  oStore.addOrderList(selectedGoods)
  
  // 跳转到确认订单页面，传递来源参数
  uni.navigateTo({
    url: '../confirm/confirm?source=cart'
  })
}

// 图片加载错误处理
const handleImageError = (e) => {
  console.log('图片加载失败:', e)
  // 可以在这里设置默认图片
}
</script>

<style lang="scss">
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

    .add {
      color: #FA4305;                  /** 橙色字体 */
      border-radius: 10rpx 30rpx 30rpx 10rpx;  /** 圆角 */
      margin-right: 20rpx;             /** 右外边距20rpx */
    }

    .subtract {
      border-radius: 30rpx 10rpx 10rpx 30rpx;  /** 圆角 */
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

.empty-cart {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 60vh;
  text-align: center;
}

page {
  background-color: #f5f5f5;
}
</style>
