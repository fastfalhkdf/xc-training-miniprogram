<template>
    <view>
        <up-swiper :list="swiperList" keyName="images" showTitle :autoplay="true" circular height="200"></up-swiper>
        <up-divider text="热门推荐" textColor="#F3AF28"></up-divider>
        
        <view class="wrap">
          <up-waterfall v-model="flowList" ref="uWaterfallRef">
            <template v-slot:left="{leftList}">
              <view class="demo-warter" v-for="(item, index) in leftList" :key="index">
                <up-lazy-load @click="toDetails(item)" threshold="-10" border-radius="10"
                  :image="item.goodsImage" :index="index"></up-lazy-load>
                <view class="demo-title">
                  {{item.goodsName}}
                </view>
                <view class="price-item">
                  <view class="demo-price">
                    {{item.specs[0].goodsPrice}}元
                  </view>
                  <view class="demo-title">
                    {{item.goodsUnit}}
                  </view>
                  <image class="carimg" :src="'/static/goodscar.png'" @click="addCar(item)"></image>
                </view>
              </view>
            </template>
            <template v-slot:right="{rightList}">
              <view class="demo-warter" v-for="(item, index) in rightList" :key="index">
                <up-lazy-load @click="toDetails(item)" threshold="-450" border-radius="10"
                  :image="item.goodsImage" :index="index"></up-lazy-load>
                <view class="demo-title">
                  {{item.goodsName}}
                </view>
                <view class="price-item">
                  <view class="demo-price">
                    {{item.specs[0].goodsPrice}}元
                  </view>
                  <view class="demo-title">
                    {{item.goodsUnit}}
                  </view>
                  <image class="carimg" :src="'/static/goodscar.png'" @click="addCar(item)"></image>
                </view>
              </view>
            </template>
          </up-waterfall>
        </view>
        <!-- 我的页面
        <view>计数器：{{uStore.count}}</view>
        <button @click="uStore.increment">增加</button>
        <button @click="uStore.decrement">减少</button> -->
    </view>
</template>

<script setup>
    import { ref,reactive } from 'vue';
    import { getSwipperListApi,getHotListApi } from '../../api/home.js';
    import { onShow } from '@dcloudio/uni-app';
    import {carStore} from '../../store/car.js'
    const cStore = carStore()
    // //轮播图静态数据
    // const swiperList = [{images: '/static/banner1.jpg', title: '促销活动'}, 
    // {images: '/static/banner2.jpg', title: '新品上市'}]
    //商品数据
    const list = [
        {
            goodsId: 1,
            goodsName: '商品1', 
            goodsImage: '/static/logo.png', 
            specs: [{specsName: '默认规格', goodsPrice: 20}], 
            goodsUnit: '份'
        },
        {
            goodsId: 2,
            goodsName: '商品2', 
            goodsImage: '/static/logo.png', 
            specs: [{specsName: '默认规格', goodsPrice: 10}], 
            goodsUnit: '份'
        }
    ]
    
    // 响应式数据定义
    const swiperList = ref()
    
    // 获取轮播图数据
    const getSwipperList = async () => {
      let res = await getSwipperListApi()
      if (res && res.code == 200) {
        swiperList.value = res.data   // 将获取的数据赋值给响应式变量
      }
    }
    
    const flowList = ref()
    
    // 获取热门商品列表
    const getHotList = async () => {
      let res = await getHotListApi()
      if (res && res.code == 200) {
        flowList.value = res.data
      }
    }
    
    //点击跳转详情页
    const toDetails = (item) => {
      uni.navigateTo({
        url: '../detail/detail?goods=' + encodeURIComponent(JSON.stringify(item))
      });
    }
    
    // 加入购物车
    const addCar = (item) => { 
        //购物车数据结构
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
    
        //赋值
        Object.assign(carData,{
            flag: true,
            goodsImage: item.goodsImage,      
            goodsName: item.goodsName,       
            specsName: item.specs[0].specsName,       
            goodsUnit: item.goodsUnit,      
            price: item.specs[0].goodsPrice,          
            num: 1,             
            goodsId: item.goodsId,         
        })
        //加入购物车
        console.log('购物车信息：',carData)
        cStore.addCar(carData)
        uni.showToast({
            title: '已加入购物车',
            icon: 'success'
        })
    }
    
    onShow(()=>{
        getSwipperList()
        getHotList()
    })
    
    // import http from '../../common/http.js'
    // http.get("/api/goods/list",{currentPage:1,pageSize: 2})
    // .then(res => {
    //     console.log('请求成功111', res.data);
    // })测试代码
    
    //导入userStore
     //import { userStore } from '../../store/user.js' 
     
    // 获取store实例 
    //const uStore = userStore() 
    //访问状态
    //console.log("状态:",uStore.count)
    // uStore.increment() //调用方法
    // uStore.decrement()

</script>

<style lang="scss">
.demo-warter {
  border-radius: 8px;      /** 卡片圆角设置为8px */
  margin: 5px;            /** 卡片外边距设置为5px */
  background-color: #ffffff;  /** 卡片背景色设置为白色 */
  padding: 8px;           /** 卡片内边距设置为8px */
  position: relative;     /** 设置相对定位 */
}

.demo-title {
  font-size: 30rpx;       /** 标题字体大小设置为30rpx */
  margin-top: 5px;        /** 标题上边距设置为5px */
  color: $u-main-color;   /** 标题文字颜色使用uView主色调 */
}

.price-item {
  display: flex;          /** 使用弹性布局 */
  align-items: center;    /** 垂直居中对齐 */
}

.demo-price {
  font-size: 30rpx;       /** 价格字体大小设置为30rpx */
  color: $u-error;        /** 价格文字颜色使用uView错误色（红色） */
  margin-top: 5px;        /** 价格上边距设置为5px */
}


.carimg {
  height: 50rpx;          /** 购物车图标高度设置为50rpx */
  width: 50rpx;           /** 购物车图标宽度设置为50rpx */
  margin-top: 5px;        /** 购物车图标上边距设置为5px */
  margin-left: 8px;       /** 购物车图标左边距设置为8px */
}

page {
  background-color: rgb(240, 240, 240);  /** 整体背景色为浅灰色 */
}

</style>