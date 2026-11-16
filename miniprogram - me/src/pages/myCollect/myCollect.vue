<template>
  <view class="my-collect-page">
    <!-- 收藏列表 -->
    <view class="collect-list" v-if="collectList.length > 0">
      <view class="collect-item" v-for="(item, index) in collectList" :key="index">
        <image 
          :src="getGoodsImage(item)" 
          class="goods-image"
          @click="toGoodsDetail(item)"
        ></image>
        <view class="goods-info" @click="toGoodsDetail(item)">
          <text class="goods-name">{{getGoodsName(item)}}</text>
          <text class="goods-desc">{{getGoodsDesc(item)}}</text>
          <view class="price-action">
            <text class="price">￥{{getGoodsPrice(item)}}</text>
            <button class="cancel-collect-btn" @click.stop="cancelCollect(item, index)">
              取消收藏
            </button>
          </view>
        </view>
      </view>
    </view>
    
    <!-- 空状态 -->
    <view v-else class="empty-state">
      <image src="/static/logo.png" class="empty-image"></image>
      <text class="empty-text">暂无收藏商品</text>
      <button class="go-shopping-btn" @click="goShopping">去逛逛</button>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad, onShow } from '@dcloudio/uni-app'
import { getCollectListApi, cancelCollectApi } from '../../api/collect.js'
import { getCategoryListApi } from '../../api/category.js'

const collectList = ref([])
const allGoodsMap = ref({}) // 存储所有商品信息，key为goodsId
const loading = ref(false)

// 获取所有商品信息（通过分类接口）
const loadAllGoods = async () => {
  try {
    const res = await getCategoryListApi()
    if (res && res.code === 200) {
      const goodsMap = {}
      // 遍历所有分类，提取商品信息
      if (Array.isArray(res.data)) {
        res.data.forEach(category => {
          if (category.goods && Array.isArray(category.goods)) {
            category.goods.forEach(goods => {
              if (goods.goodsId) {
                goodsMap[goods.goodsId] = goods
              }
            })
          }
        })
      }
      allGoodsMap.value = goodsMap
    }
  } catch (error) {
    console.error('获取商品信息失败:', error)
  }
}

// 获取收藏列表并补充商品信息
const loadCollectList = async () => {
  const openid = uni.getStorageSync('openId')
  if (!openid) {
    uni.showToast({
      title: '请先登录',
      icon: 'none'
    })
    return
  }
  
  loading.value = true
  
  try {
    // 先获取所有商品信息
    await loadAllGoods()
    
    // 再获取收藏列表
    const res = await getCollectListApi({ openid })
    if (res && res.code === 200) {
      const collects = res.data || []
      
      // 将收藏列表与商品信息合并
      collectList.value = collects.map(collect => {
        const goodsId = collect.goodsId
        const goodsInfo = allGoodsMap.value[goodsId]
        
        // 如果收藏记录中已有商品信息，优先使用；否则从商品信息中补充
        if (goodsInfo) {
          return {
            ...collect,
            // 商品名称
            goodsName: collect.goodsName || goodsInfo.goodsName || '',
            // 商品图片
            goodsImage: collect.goodsImage || goodsInfo.goodsImage || '/static/logo.png',
            // 商品描述
            goodsDesc: collect.goodsDesc || goodsInfo.goodsDesc || goodsInfo.goodsDescribe || '',
            // 商品单位
            goodsUnit: collect.goodsUnit || goodsInfo.goodsUnit || '件',
            // 商品规格
            specs: collect.specs || goodsInfo.specs || [],
            // 价格（优先使用规格中的价格）
            price: collect.price || (goodsInfo.specs && goodsInfo.specs[0] ? goodsInfo.specs[0].goodsPrice : '') || goodsInfo.goodsPrice || ''
          }
        } else {
          // 如果没有找到商品信息，使用收藏记录中的信息
          return {
            ...collect,
            goodsName: collect.goodsName || '',
            goodsImage: collect.goodsImage || '/static/logo.png',
            goodsDesc: collect.goodsDesc || collect.goodsDescribe || '',
            goodsUnit: collect.goodsUnit || '件',
            specs: collect.specs || [],
            price: collect.price || collect.goodsPrice || ''
          }
        }
      })
    }
  } catch (error) {
    console.error('获取收藏列表失败:', error)
    uni.showToast({
      title: '获取收藏失败',
      icon: 'none'
    })
  } finally {
    loading.value = false
  }
}

// 获取商品图片
const getGoodsImage = (item) => {
  if (item.goodsImage) {
    // 如果是多个图片用逗号分隔，取第一张
    return item.goodsImage.split(',')[0]
  }
  return '/static/logo.png'
}

// 获取商品名称
const getGoodsName = (item) => {
  return item.goodsName || '未知商品'
}

// 获取商品描述
const getGoodsDesc = (item) => {
  return item.goodsDesc || item.goodsDescribe || '暂无描述'
}

// 获取商品价格
const getGoodsPrice = (item) => {
  // 优先使用规格中的价格
  if (item.specs && item.specs.length > 0 && item.specs[0].goodsPrice) {
    return item.specs[0].goodsPrice
  }
  // 其次使用直接的价格字段
  if (item.price) {
    return item.price
  }
  if (item.goodsPrice) {
    return item.goodsPrice
  }
  return '0.00'
}

// 取消收藏
const cancelCollect = async (item, index) => {
  const openid = uni.getStorageSync('openId')
  if (!openid) {
    uni.showToast({
      title: '请先登录',
      icon: 'none'
    })
    return
  }
  
  uni.showModal({
    title: '确认取消',
    content: '确定要取消收藏这个商品吗？',
    success: async (res) => {
      if (res.confirm) {
        try {
          const result = await cancelCollectApi({
            openid: openid,
            goodsId: item.goodsId
          })
          
          if (result && result.code === 200) {
            // 从列表中移除该商品
            collectList.value.splice(index, 1)
            uni.showToast({
              title: '取消收藏成功',
              icon: 'success'
            })
          }
        } catch (error) {
          console.error('取消收藏失败:', error)
          uni.showToast({
            title: '操作失败',
            icon: 'none'
          })
        }
      }
    }
  })
}

// 跳转到商品详情
const toGoodsDetail = (item) => {
  // 构建商品数据，跳转到详情页
  const goodsData = {
    goodsId: item.goodsId,
    goodsName: getGoodsName(item),
    goodsImage: getGoodsImage(item),
    goodsDesc: getGoodsDesc(item),
    goodsUnit: item.goodsUnit || '件',
    specs: item.specs && item.specs.length > 0 ? item.specs : [{ 
      specsName: '默认规格', 
      goodsPrice: getGoodsPrice(item) 
    }]
  }
  
  uni.navigateTo({
    url: '../detail/detail?goods=' + encodeURIComponent(JSON.stringify(goodsData))
  })
}

// 去逛逛
const goShopping = () => {
  uni.switchTab({
    url: '/pages/index/index'
  })
}

onLoad(() => {
  loadCollectList()
})

onShow(() => {
  // 页面显示时刷新收藏列表
  loadCollectList()
})
</script>

<style lang="scss">
.my-collect-page {
  background-color: #f5f5f5;
  min-height: 100vh;
  padding: 20rpx;
}

.collect-list {
  .collect-item {
    display: flex;
    background-color: #fff;
    border-radius: 10rpx;
    padding: 20rpx;
    margin-bottom: 20rpx;
    
    .goods-image {
      width: 160rpx;
      height: 160rpx;
      border-radius: 8rpx;
      margin-right: 20rpx;
      flex-shrink: 0;
    }
    
    .goods-info {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      min-width: 0;
      
      .goods-name {
        font-size: 30rpx;
        color: #333;
        font-weight: bold;
        margin-bottom: 10rpx;
        // 限制显示两行
        display: -webkit-box;
        -webkit-box-orient: vertical;
        -webkit-line-clamp: 2;
        overflow: hidden;
        word-break: break-all;
      }
      
      .goods-desc {
        font-size: 24rpx;
        color: #666;
        margin-bottom: 20rpx;
        // 限制显示两行
        display: -webkit-box;
        -webkit-box-orient: vertical;
        -webkit-line-clamp: 2;
        overflow: hidden;
        word-break: break-all;
      }
      
      .price-action {
        display: flex;
        justify-content: space-between;
        align-items: center;
        
        .price {
          font-size: 32rpx;
          color: #f44545;
          font-weight: bold;
        }
        
        .cancel-collect-btn {
          padding: 12rpx 24rpx;
          background-color: #f5f5f5;
          color: #666;
          border: none;
          border-radius: 20rpx;
          font-size: 24rpx;
          flex-shrink: 0;
        }
      }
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
    margin-bottom: 40rpx;
  }
  
  .go-shopping-btn {
    padding: 20rpx 40rpx;
    background-color: #f3af28;
    color: #fff;
    border: none;
    border-radius: 40rpx;
    font-size: 28rpx;
  }
}
</style>
