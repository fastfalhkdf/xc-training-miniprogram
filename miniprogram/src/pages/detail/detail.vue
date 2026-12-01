<template>
    <view>
        <!-- 轮播图区域：展示商品图片 -->
        <up-swiper :list="state.swiperList" 
                keyName="images" showTitle :autoplay="true" circular height="200"></up-swiper>
        <!-- 商品信息区域：显示商品标题和价格 -->
        <view class="info">
          <view class="title">
            {{state.title}}
          </view>
          <view class="price">
            {{state.price}}元<span class="goodsUnit">{{state.goodsUnit}}</span>
          </view>
        </view>
        <!-- 规格选择区域：可选择不同规格的商品 -->
        <view class="spec-driver">
          规格
        </view>
        <view class="specs">
            <!-- .specs[0].goodsPrice -->
            <view v-for="(item,index) in state.specs"
                  @click="change(index, {specsName: item.specsName, goodsPrice: item.goodsPrice})" 
                  :class="{active:index == currentSpecs ? true:false}" class="item">
                {{item.specsName}}
            </view>
        </view>
        
        <!-- 详情/评论选项卡：切换显示商品详情或评论 -->
        <view class="detalis">
          <view @click="tabClick(0)" class="left" :class="[xqItemActive]">
            详情
          </view>
          <view @click="tabClick(1)" class="right" :class="[plItemActive]">
            评论
          </view>
        </view>
        <swiper :style="{height:400+'px'}" class="swiper-box" :current="current" @animationfinish="animationfinish">
          <!-- 商品详情 -->
          <swiper-item class="swiper-item">
              <scroll-view scroll-y style="height: 100%;width: 100%;">
                  <view id="content-wrap0" class="page-box">
                      <div>{{state.goodsDesc}}</div>
                  </view>
              </scroll-view>
          </swiper-item>
          <swiper-item class="swiper-item">
            <scroll-view scroll-y style="height: 100%;width: 100%;">
              <view id="content-wrap1" class="page-box">
                <view v-if="commentList.length > 0">
                  <view class="comment" v-for="(item, index) in commentList" :key="index">
                    <view class="left">
                      <image :src="item.avatarUrl || '/static/avatar.png'" mode="aspectFill"></image>
                    </view>
                    <view class="right">
                      <view class="top">
                        <view class="name">{{item.nickName || '匿名用户'}}</view>
                      </view>
                      <view class="content">{{item.commentText}}</view>
                      <view class="bottom">
                        {{item.createTime}}
                      </view>
                    </view>
                  </view>
                </view>
                <view v-else class="no-comment">
                  <text>暂无评论</text>
                </view>
              </view>
            </scroll-view>
          </swiper-item>
        </swiper>
        
        <!-- 内容区域：展示商品详情或评论内容 -->
        
        <!-- 底部导航栏区域：底部固定导航，包含首页、收藏、购物车等功能 -->
        <view class="navigation">
          <view class="left">
            <!-- 首页按钮 -->
            <view class="item" @click="toHome">
              <up-icon name="home" :size="20" :color="$u.color['contentColor']"></up-icon>
              <view class="text u-line-1">首页</view>
            </view>
            <!-- 收藏按钮 -->
            <view class="item" @click="toCollect">
              <up-icon :color="hasCollectColor" name="star" :size="20"></up-icon>
              <view class="text u-line-1">收藏</view>
            </view>
            <!-- 购物车 -->
            <view class="item car" @click="toCar">
               <!-- 购物车徽标 -->
              <up-badge class="car-num" :value="cStore.carCount" type="error" :offset="[-3, -6]" :absolute="true" max="99"></up-badge>
              <!-- 购物车按钮 -->
              <up-icon name="shopping-cart" :size="20" :color="$u.color['contentColor']"></up-icon>
              <view class="text u-line-1">购物车</view>
            </view>
          </view>
          <view class="right">
            <!-- 加入购物车、立即购买按钮 -->
            <view class="cart btn u-line-1" @click="addCar">加入购物车</view>
            <view class="buy btn u-line-1" @click="addBuy">立即购买</view>
          </view>
        </view>
    </view>
</template>

<script setup>
    const swiperList = [{images: '/static/banner1.jpg', title: '商品展示图1'}, 
    {images: '/static/banner2.jpg', title: '商品展示图2'},
    {images: '/static/banner3.jpg', title: '商品展示图3'}];
    import { ref,reactive } from 'vue';
    import { onLoad } from '@dcloudio/uni-app';
	import {carStore} from '../../store/car.js'
	import { orderStore } from '../../store/order.js'
	import { addCollectApi, cancelCollectApi, hasCollectApi } from '../../api/collect.js'
	import { getCommentListApi } from '../../api/comment.js'
	const cStore = carStore()
	const oStore = orderStore()
    
    //高亮样式
    const xqItemActive = ref("item-active")
    const plItemActive = ref("item")
    //当前选项卡索引
    const current = ref(0)
    
    //切换详情和评论
    const tabClick = (index) => {
        if(index == 0){//详情
            xqItemActive.value = "item-active"
            plItemActive.value = "item"
            current.value = 0
        }else if(index == 1){//评论
            xqItemActive.value = "item"
            plItemActive.value = "item-active"
            current.value = 1
        }
    }
	
	//当前选中规格索引
	const currentSpecs = ref(0)
	// 规格点击事件
	const change = (index, item) => {
	    //更新购物车规格、价格
	    carData.price = item.goodsPrice
	    carData.specsName = item.specsName
	    currentSpecs.value = index  // 更新当前选中规格的索引
	
	    console.log(`当前选中的规格:`,index,item.specsName,item.goodsPrice) 
	}
	
	// 加入购物车
	const addCar = () => {   
	    console.log('购物车信息：',carData)
	    cStore.addCar(carData)
	    uni.showToast({
	        title: '已加入购物车',
	        icon: 'success'
	    })
	}
	
	const carData = reactive({
	    flag: true,
	    goodsImage: '',      // 商品图片
	    goodsName: '',       // 商品名称
	    specsName: '',       // 规格名称
	    goodsUnit: '',      // 商品单位
	    price: '',           // 价格
	    num: 1,              // 数量
	    goodsId: '',         // 商品ID
	})
    
    onLoad((options) => {
        if(!options.goods){
            throw new Error('goods 属性缺失');
        }
        console.log("解码前====>",options.goods)
        // 解码传入的参数
        const decodedGoods = decodeURIComponent(options.goods);
        // 解析 JSON 字符串
        const goods = JSON.parse(decodedGoods);
        console.log('解码后===>',goods)    
        
        //(新增以下代码) 赋值
            Object.assign(state, {
                swiperList: goods.goodsImage.split(','),
                title: goods.goodsName,
                price: goods.specs[0].goodsPrice,
                goodsUnit: goods.goodsUnit,
                specs: goods.specs,
                goodsDesc: goods.goodsDesc,
                goodsId: goods.goodsId
            })
			
			console.log('state===>',state)
			
			Object.assign(carData,{
					flag:true,
					goodsImage:goods.goodsImage.split(',')[0],
					goodsName:goods.goodsName,
					specsName:goods.specs[0].specsName,
					goodsUnit:goods.goodsUnit,
					price:goods.specs[0].goodsPrice,
					num:1,
					goodsId:goods.goodsId
				})
				
			// 检查收藏状态
			checkCollectStatus()
			// 获取评论列表
			getCommentList()
    })
    
    const state = reactive({
        swiperList: [],
        title: '',
        price: 0,
        goodsUnit: '',
        specs: [],
        goodsDesc: '',
        goodsId: ''
    })
    
    // 收藏相关状态
    const hasCollect = ref(false)
    const hasCollectColor = ref('#999999')
    
    // 评论列表
    const commentList = ref([])
    
    // 页面跳转函数
    const toHome = () => {
        uni.switchTab({
            url: '/pages/index/index'
        })
    }
    
    const toCar = () => {
        uni.switchTab({
            url: '/pages/car/car'
        })
    }
    
    const toCollect = async () => {
        const openid = uni.getStorageSync('openId')
        if (!openid) {
            uni.showToast({
                title: '请先登录',
                icon: 'none'
            })
            return
        }
        
        try {
            if (hasCollect.value) {
                // 取消收藏
                await cancelCollectApi({
                    openid: openid,
                    goodsId: state.goodsId
                })
                hasCollect.value = false
                hasCollectColor.value = '#999999'
                uni.showToast({
                    title: '取消收藏成功',
                    icon: 'success'
                })
            } else {
                // 添加收藏
                await addCollectApi({
                    openid: openid,
                    goodsId: state.goodsId
                })
                hasCollect.value = true
                hasCollectColor.value = '#F3AF28'
                uni.showToast({
                    title: '收藏成功',
                    icon: 'success'
                })
            }
        } catch (error) {
            console.error('收藏操作失败:', error)
            uni.showToast({
                title: '操作失败',
                icon: 'none'
            })
        }
    }
    
    const addBuy = () => {
        // 立即购买功能 - 直接跳转到订单确认页面
        
        // 创建订单商品数据
        const orderItem = {
            flag: true,  // 默认选中
            goodsImage: carData.goodsImage,
            goodsName: carData.goodsName,
            specsName: carData.specsName,
            goodsUnit: carData.goodsUnit,
            price: carData.price,
            num: carData.num,
            goodsId: carData.goodsId
        }
        
        // 将商品添加到订单store（单个商品）
        oStore.addOrderList([orderItem])
        
        // 跳转到确认订单页面，传递来源参数
        uni.navigateTo({
            url: '../confirm/confirm?source=buy'
        })
    }
    
    // 检查是否已收藏
    const checkCollectStatus = async () => {
        const openid = uni.getStorageSync('openId')
        if (!openid || !state.goodsId) return
        
        try {
            const res = await hasCollectApi({
                openid: openid,
                goodsId: state.goodsId
            })
            if (res && res.code === 200) {
                hasCollect.value = res.data === '1'
                hasCollectColor.value = hasCollect.value ? '#F3AF28' : '#999999'
            }
        } catch (error) {
            console.error('检查收藏状态失败:', error)
        }
    }
    
    // 获取评论列表
    const getCommentList = async () => {
        if (!state.goodsId) return
        
        try {
            const res = await getCommentListApi({
                goodsId: state.goodsId
            })
            if (res && res.code === 200) {
                commentList.value = res.data || []
            }
        } catch (error) {
            console.error('获取评论列表失败:', error)
        }
    }
    
    // swiper滑动结束事件
    const animationfinish = (e) => {
        const currentIndex = e.detail.current
        if (currentIndex === 0) {
            xqItemActive.value = "item-active"
            plItemActive.value = "item"
        } else if (currentIndex === 1) {
            xqItemActive.value = "item"
            plItemActive.value = "item-active"
        }
        current.value = currentIndex
    }
</script>

<style lang="scss">
    .info {
      display: flex;            /** 使用弹性布局 */
      align-items: center;      /** 垂直居中对齐 */
      background-color: #fff;   /** 背景色白色 */
    }
    
    .title {
      color: #313131;          /** 字体颜色深灰 */
      font-weight: bold;        /** 粗体 */
      padding: 20rpx;          /** 内边距20rpx */
      font-size: 30rpx;        /** 字体大小30rpx */
    }
    
    .price {
      color: #F3AF28;          /** 字体颜色橙色 */
      padding: 20rpx;          /** 内边距20rpx */
      font-weight: bold;        /** 粗体 */
    }
    
    .goodsUnit {
      padding-left: 3rpx;      /** 左内边距3rpx */
      color: #000;             /** 字体颜色黑色 */
    }
    
    .navigation {
      display: flex;          /** 使用弹性布局 */
      margin-top: 100rpx;     /** 顶部边距100rpx */
      border: solid 2rpx #f2f2f2;  /** 边框样式 */
      background-color: #ffffff;   /** 背景色白色 */
      padding: 16rpx 0;       /** 内边距上下16rpx */
      position: fixed;        /** 固定定位 */
      width: 100%;           /** 宽度100% */
      bottom: 0;             /** 距离底部0 */
      justify-content: space-between;  /** 主轴两端对齐 */
      z-index: 999;          /** 层叠层级 */
    
      .left {
        display: flex;       /** 使用弹性布局 */
        font-size: 20rpx;    /** 字体大小20rpx */
    
        .item {
          margin: 0 20rpx;  /** 左右外边距20rpx */
    
          &.car {
            text-align: center;  /** 文本居中 */
            position: relative;  /** 相对定位 */
    
            .car-num {
              position: absolute;  /** 绝对定位 */
              top: -10rpx;        /** 顶部-10rpx */
              right: -10rpx;      /** 右侧-10rpx */
            }
          }
        }
      }
    
      .right {
        display: flex;           /** 使用弹性布局 */
        font-size: 28rpx;        /** 字体大小28rpx */
        align-items: center;     /** 垂直居中对齐 */
        margin-right: 1rpx;      /** 右外边距1rpx */
    
        .btn {
          line-height: 66rpx;    /** 行高66rpx */
          padding: 0 30rpx;      /** 内边距左右30rpx */
          border-radius: 36rpx;  /** 圆角36rpx */
          color: #ffffff;        /** 文字颜色白色 */
        }
    
        .cart {
          background-color: #ed3f14;  /** 红色背景 */
          margin-right: 30rpx;        /** 右外边距30rpx */
        }
    
        .buy {
          background-color: #F3AF28;  /** 橙色背景 */
        }
      }
    }
    
    .spec-driver {
      display: flex;              /** 使用弹性布局 */
      align-items: center;        /** 垂直居中对齐 */
      padding: 10rpx 20rpx;      /** 内边距上下10rpx左右20rpx */
      font-weight: bold;          /** 粗体 */
      background-color: #f0f0f0;  /** 背景色浅灰 */
    }
    
    .specs {
      display: flex;              /** 使用弹性布局 */
      flex-wrap: wrap;            /** 换行显示 */
      background-color: #fff;     /** 背景色白色 */
      padding: 15rpx 20rpx;      /** 内边距上下15rpx左右20rpx */
      margin: 10px 0px;          /** 外边距上下10px */
    
      .item {
        margin: 0px 10px;        /** 外边距左右10px */
        padding: 5px 20px;       /** 内边距上下5px左右20px */
        border: solid 1px #E2E2E2;  /** 边框样式 */
        border-radius: 5px;       /** 圆角5px */
      }
    
      .active {
        padding: 5px 20px;       /** 内边距上下5px左右20px */
        margin: 0px 10px;        /** 外边距左右10px */
        border: solid 1px #E2E2E2;  /** 边框样式 */
        border-radius: 5px;       /** 圆角5px */
        background-color: #F3AF28;  /** 背景色橙色 */
        color: #fff;             /** 字体颜色白色 */
      }
    }
    
    .detalis {
      display: flex;              /** 使用弹性布局 */
      padding: 0px 5px;          /** 内边距左右5px */
    
      .item {
        flex-grow: 1;             /** 弹性增长 */
        display: flex;            /** 使用弹性布局 */
        align-items: center;      /** 垂直居中对齐 */
        justify-content: center;  /** 水平居中对齐 */
        padding: 7px;            /** 内边距7px */
      }


	.left {
        border-top-left-radius: 5px;    /** 左上圆角5px */
        border-bottom-left-radius: 5px;  /** 左下圆角5px */
        border-top: 1px solid #E2E2E2;   /** 顶边框 */
        border-bottom: 1px solid #E2E2E2; /** 底边框 */
        border-left: 1px solid #E2E2E2;  /** 左边框 */
      }
    
      .right {
        border-top-right-radius: 5px;   /** 右上圆角5px */
        border-bottom-right-radius: 5px; /** 右下圆角5px */
        border: 1px solid #E2E2E2;      /** 边框 */
      }
    
      .item-active {
        flex-grow: 1;             /** 弹性增长 */
        display: flex;            /** 使用弹性布局 */
        align-items: center;      /** 垂直居中对齐 */
        justify-content: center;  /** 水平居中对齐 */
        padding: 7px;            /** 内边距7px */
        background-color: #f0f0f0; /** 背景色浅灰 */
      }
    }
    
    .swiper-box {
      flex: 1;                    /** 弹性增长为1 */
    }
    
    .page-box {
      padding: 20rpx;            /** 内边距20rpx */
    }
    
    .comment {
      display: flex;              /** 使用弹性布局 */
      padding: 30rpx;            /** 内边距30rpx */
    
      .left {
        image {
          width: 64rpx;          /** 宽度64rpx */
          height: 64rpx;         /** 高度64rpx */
          border-radius: 50%;     /** 圆形边框 */
          background-color: #f2f2f2; /** 背景色灰色 */
        }
      }
    
      .right {
        flex: 1;                 /** 弹性增长 */
        padding-left: 20rpx;     /** 左内边距20rpx */
        font-size: 30rpx;        /** 字体大小30rpx */
    
        .top {
          display: flex;         /** 使用弹性布局 */
          justify-content: space-between; /** 主轴两端对齐 */
          align-items: center;   /** 垂直居中对齐 */
          margin-bottom: 10rpx;  /** 下外边距10rpx */
    
          .name {
            color: #5677fc;      /** 蓝色字体 */
          }
        }
    
        .content {
          margin-bottom: 10rpx;  /** 下外边距10rpx */
        }
    
        .reply-box {
          background-color: rgb(242, 242, 242); /** 背景色灰色 */
          border-radius: 12rpx;   /** 圆角12rpx */
    
          .item {
            padding: 20rpx;      /** 内边距20rpx */
            border-bottom: solid 2rpx $u-border-color; /** 底边框 */
          }
    
          .all-reply {
            padding: 20rpx;      /** 内边距20rpx */
            display: flex;       /** 使用弹性布局 */
            color: #5677fc;      /** 蓝色字体 */
            align-items: center; /** 垂直居中对齐 */
    
            .more {
              margin-left: 6rpx; /** 左外边距6rpx */
            }
          }
        }
    
        .bottom {
          margin-top: 20rpx;     /** 上外边距20rpx */
          display: flex;         /** 使用弹性布局 */
          font-size: 24rpx;      /** 字体大小24rpx */
          color: #9a9a9a;        /** 灰色字体 */
    
          .reply {
            color: #5677fc;      /** 蓝色字体 */
            margin-left: 10rpx;  /** 左外边距10rpx */
          }
        }
      }
    }
</style>
    
    .no-comment {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 200rpx;
      color: #999999;
      font-size: 28rpx;
    }