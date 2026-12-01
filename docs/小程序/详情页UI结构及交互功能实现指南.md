# 详情页结构分析

## 1. 整体布局结构

详情页采用垂直布局，主要分为以下几个部分：
- 轮播图区域：展示商品图片
- 导航栏区域：底部固定导航，包含首页、收藏、购物车等功能
- 商品信息区域：显示商品标题和价格
- 规格选择区域：可选择不同规格的商品
- 详情/评论选项卡：切换显示商品详情或评论
- 内容区域：展示商品详情或评论内容

## 2. 轮播图区域

### 组件类型
`<up-swiper>` - uView Plus 轮播图组件

### 关键属性
- `:list="swiperList"` - 轮播图数据源（已替换为静态数据）
- `keyName="images"` - 指定图片字段名
- `showTitle` - 显示标题
- `:autoplay="true"` - 自动播放
- `circular` - 循环播放
- `height="200"` - 设置高度为200rpx

### 结构代码

```js
const swiperList = [{images: '/static/banner1.jpg', title: '商品展示图1'}, 
{images: '/static/banner2.jpg', title: '商品展示图2'},
{images: '/static/banner3.jpg', title: '商品展示图3'}];
```

```vue
<up-swiper :list="swiperList" 
		keyName="images" showTitle :autoplay="true" circular height="200"></up-swiper>
```

### 说明
- `:list` 属性原为动态数据 `swiperList`，已替换为静态数组，确保静态页面正常显示
- 静态数据包含轮播图的基本结构，包括图片路径和标题
- 静态数据使用本地图片路径 `/static/banner*.jpg` 作为占位符

### 样式代码
```scss
/* 轮播图组件本身由 uView Plus 提供样式，高度固定为200rpx */
/* 支持自动播放和循环滚动 */
```

## 3. 底部导航栏区域

### 布局结构

```vue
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
      <up-badge class="car-num" :value="3" type="error" :offset="[-3, -6]" :absolute="true" max="99"></up-badge>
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
```

### 左侧功能按钮
- **首页按钮**: 使用 `<up-icon name="home">`，点击跳转到首页
- **收藏按钮**: 使用 `<up-icon name="star">`，根据 `hasCollect` 状态显示不同颜色
- **购物车按钮**: 使用 `<up-icon name="shopping-cart">`，带有购物车数量徽标

### 右侧操作按钮
- **加入购物车按钮**: 红色背景，点击执行加入购物车操作
- **立即购买按钮**: 橙色背景，点击执行立即购买操作

### 说明
- `:value` 属性原为动态数据 `carCount`，已替换为静态值 `3`，确保静态页面正常显示
- `:color` 属性原为条件渲染的动态颜色，已替换为统一的 `hasCollectColor` 变量

### 样式代码
```scss
<style lang="scss">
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
</style>
```

## 4. 商品信息区域

### 商品标题
- 显示在 `.title` 类的容器中
- 样式：深色字体，粗体，字号30rpx，内边距20rpx

### 商品价格
- 显示在 `.price` 类的容器中
- 样式：橙色字体，粗体，包含单位信息

### 结构代码
```vue
<view class="info">
  <view class="title">
    商品名称示例
  </view>
  <view class="price">
    99.9元<span class="goodsUnit">件</span>
  </view>
</view>
```

### 说明
- `{{title}}` 原为动态数据，已替换为静态文本 "商品名称示例"
- `{{price}}` 和 `{{goodsUnit}}` 原为动态数据，已替换为静态值 "99.9" 和 "件"

### 样式代码
```scss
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
```

## 5. 规格选择区域

### 规格标题
- "规格" 文字显示在 `.spec-driver` 容器中

### 规格选项
- 使用 `v-for` 循环渲染规格列表
- 每个规格项为 `.item` 类的容器
- 当前选中项添加 `.active` 类，显示不同样式

### 结构代码
```vue
<view class="spec-driver">
  规格
</view>
<view class="specs">
  <view @click="change(0, {specsName: '规格1', goodsPrice: 99.9})" :class="{active:true}" class="item">
    规格1
  </view>
  <view @click="change(1, {specsName: '规格2', goodsPrice: 129.9})" :class="{active:false}" class="item">
    规格2
  </view>
</view>
```

### 说明
- `v-for` 循环渲染原为动态数据 `specs`，已替换为静态数组
- `:class` 绑定原为动态计算，已替换为静态布尔值
- `@click` 事件原为动态参数，已替换为静态对象 `{specsName: '规格X', goodsPrice: XX.X}`

### 样式代码
```scss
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
```

## 6. 选项卡区域

### 详情/评论切换
- 左侧"详情"标签，点击切换到详情内容
- 右侧"评论"标签，点击切换到评论内容
- 当前激活项显示不同样式

### Swiper 组件
- 使用原生 `<swiper>` 组件实现滑动切换
- 包含两个 `<swiper-item>`：详情和评论

### 结构代码
```vue
<view class="detalis">
  <view @click="tabClick(0)" class="left" :class="['item-active']">
    详情
  </view>
  <view @click="tabClick(1)" class="right" :class="['item']">
    评论
  </view>
</view>
<swiper :style="{height:400+'px'}" class="swiper-box" :current="1" @animationfinish="animationfinish">
  <swiper-item class="swiper-item">
    <scroll-view scroll-y style="height: 100%;width: 100%;">
      <view id="content-wrap0" class="page-box">
        <div>商品详情内容示例</div>
      </view>
    </scroll-view>
  </swiper-item>
  <swiper-item class="swiper-item">
    <scroll-view scroll-y style="height: 100%;width: 100%;">
      <view id="content-wrap1" class="page-box">
        <view>
          <view class="comment">
            <view class="left">
              <image src="/static/avatar.png" mode="aspectFill"></image>
            </view>
            <view class="right">
              <view class="top">
                <view class="name">用户名1</view>
              </view>
              <view class="content">评论内容示例</view>
              <view class="bottom">
                2023-01-01
              </view>
            </view>
          </view>
        </view>
      </view>
    </scroll-view>
  </swiper-item>
</swiper>
```

### 说明
- `:class` 绑定原为动态计算 `[tabIndex == 0 ? 'item-active':'item']`，已替换为静态数组
- `:current` 属性原为动态数据 `swiperCurrent`，已替换为静态值 `0`
- `:style` 中的高度原为动态计算 `swiperHeight`，已替换为静态值 `400`
- 评论列表原为 `v-for` 循环渲染 `commentList`，已替换为静态评论项

### 样式代码
```scss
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
```

## 7. 内容区域

### 商品详情内容
- 使用 `<up-parse>` 组件解析并显示商品详情内容
- 支持富文本格式

### 评论内容
- 循环显示评论列表
- 每条评论包含头像、用户名、评论内容和时间

### 说明
- 评论区域展示了静态评论数据结构，包含用户头像、用户名、评论内容和时间
- `:src` 属性原为动态数据 `http.baseUrl+res.avatarUrl`，已替换为静态路径 `/static/avatar.png`
- 评论内容原为 `{{res.nickName}}`、`{{res.commentText}}`、`{{res.createTime}}`，已替换为静态文本

### 样式代码
```scss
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
```

## 8. 数据处理逻辑

### 页面加载
- 通过 `onLoad` 钩子接收从首页传递的商品数据
- 解析并设置商品信息到响应式对象
- 绑定数据到各个组件
- 初始化购物车

#### 通过 `onLoad` 生命周期函数接收从首页传递的商品数据

onShow() : 页面显示的时候会调用，每一次显示都会调用

onLoad()：首次显示会被调用

都是页面加载时调用

```js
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
})
```

#### 解析并设置商品信息到响应式变量

定义响应式对象

```js
const state = reactive({
    swiperList: [],
    title: '',
    price: 0,
    goodsUnit: '',
    specs: [],
    goodsDesc: ''
})
```

赋值

```js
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
        goodsDesc: goods.goodsDesc
	})
    //
    console.log('state===>',state)
})
```

#### 绑定数据

```vue
<!-- 轮播图区域 -->
<up-swiper :list="state.swiperList"
				keyName="images" showTitle :autoplay="true" circular height="200"></up-swiper>
```

```vue
<!-- 商品信息区域  -->	
<view class="info">
    <view class="title">
        {{state.title}}
    </view>
    <view class="price">
        {{state.price}}元<span class="goodsUnit">{{state.goodsUnit}}</span>
    </view>
</view>
```

```vue
<!-- 规格选择区域 -->		
<view class="spec-driver">
    规格
</view>
<view class="specs">
    <!-- .specs[0].goodsPrice -->
    <view v-for="(item,index) in state.specs"
          @click="change(index, {specsName: item.specsName, goodsPrice: item.goodsPrice})" 
          :class="{active:true}" class="item">
        {{item.specsName}}
    </view>
</view>
```

```vue
<!-- 商品详情 -->
<swiper-item class="swiper-item">
    <scroll-view scroll-y style="height: 100%;width: 100%;">
        <view id="content-wrap0" class="page-box">
            <div>{{state.goodsDesc}}</div>
        </view>
    </scroll-view>
</swiper-item>
```

#### 初始化购物车	

```js
//1.（新增代码） 购物车的数据结构定义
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

	//赋值
	Object.assign(state, {
		swiperList: goods.goodsImage.split(','),
		title: goods.goodsName,
		price: goods.specs[0].goodsPrice,
		goodsUnit: goods.goodsUnit,
		specs: goods.specs,
		goodsDesc: goods.goodsDesc,
		goodsId:goods.goodsId
    })
	
	//2.（新增以下代码）初始化购物车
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
})
```
### 交互功能

- **详情、评论选项卡切换**：商品详情、评论选项卡点击切换
- **规格切换**: 点击规格项切换当前选中的规格
- **加入购物车**: 将商品添加到购物车
- **修改首页的加入购车**：点击购物车图标加入购物车
- **收藏功能**: 切换收藏状态并调用相关API - 自行实现
- **获取评论列表**：从后端服务查询评论列表 - 自行实现
- **页面跳转**: 首页、购物车、立即购买按钮点击跳转 - 自行实现

#### 选项卡切换

1. 选项卡切换时，内容区域显示相对应的内容，该功能通过`<swiper>`的`current`属性实现

2. 选项卡切换时，被选中的需要高亮样式，该功能通过`<view>`的`class`属性实现
3. 实现步骤如下：

定义三个变量：`xqItemActive`,`plItemActive`、`current`分别表示详情的高亮样式、评论的高亮样式及当前选项卡的索引

定义点击事件触发的函数：该函数通过`index`判断点击的是详情还是评论，然后设置详情和评论的不同样式，并指定当前选项卡索引

文件位置：[src/detail/detail.vue]

```js
import {ref} from 'vue';

// 高亮样式
const xqItemActive = ref("item-active");
const plItemActive = ref("item");
//当前选项卡索引
const current = ref(0);

// 切换详情和评论
const tabClick = (index) => {
    if(index == 0){ //详情
        xqItemActive.value = "item-active"
        plItemActive.value = "item"
        current.value = 0
    }else if(index ==1){ //评论
        xqItemActive.value = "item"
        plItemActive.value = "item-active"
        current.value= 1
    }
}
```

在组件中绑定以上三个变量

文件位置：[src/detail/detail.vue]

```vue
<!--- - 详情/评论选项卡：切换显示商品详情或评论-->
<view class="detalis">
    <view @click="tabClick(0)" class="left" :class="[xqItemActive]">
        详情
    </view>
    <view @click="tabClick(1)" class="right" :class="[plItemActive]">
        评论
    </view>
</view>
<swiper :style="{height:400+'px'}" class="swiper-box" :current="current" @animationfinish="animationfinish">
    ....省略
```

#### 规格切换

点击规格项切换当前选中的规格

文件位置：[src/detail/detail.vue]

`@click`点击事件，调用`change`,传递参数，如：当前选中规格的索引，规格名称和当前规格的价格

```vue
<view v-for="(item,index) in state.specs"
      @click="change(index, {specsName: item.specsName, goodsPrice: item.goodsPrice})" 
      :class="{active:true}" class="item">
    {{item.specsName}}
</view>
```

文件位置：[src/detail/detail.vue]

定义`change`函数，更新购物车规格、价格，并更新当前选中规格的索引

```js
//当前选中规格索引
const currentSpecs = ref(0)
// 规格点击事件
const change = (index, item) => {
    //更新购物车规格、价格
    carData.price = item.goodsPrice
    carData.specsName = item.specsName
    current.value = index  // 更新当前选中规格的索引

    console.log(`当前选中的规格:`,index,item.specsName,item.goodsPrice) 
}
```

高亮样式切换：`:class="{active:index == currentSpecs ? true:false}"`

```vue
<view v-for="(item,index) in state.specs"
      @click="change(index, {specsName: item.specsName, goodsPrice: item.goodsPrice})" 
      :class="{active:true}" class="item">
    {{item.specsName}}
</view>
```



#### 加入购物车

点击加入购物车按钮，将购物车商品存储在Pinia Store中

##### 业务逻辑：

1. 查找购物车中是否已存在相同商品（相同的goodsId和specsName）
2. 如果已存在，则增加数量
3. 如果不存在，则添加新商品

文件位置：[src/store/car.js]

```js
import { defineStore } from 'pinia'

export const carStore = defineStore('car', {
  // state: 定义状态
  state: () => ({
    carList: []
  }),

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
```

##### 点击加购物车

文件位置：[src/detail/detail.vue]

```vue
<view class="cart btn u-line-1" @click="addCar">加入购物车</view>
```

```js
import {carStore} from '../../store/car.js'
const cStore = carStore()

// 加入购物车
const addCar = () => {   
    console.log('购物车信息：',carData)
    cStore.addCar(carData)
    uni.showToast({
        title: '已加入购物车',
        icon: 'success'
    })
}
```

#### 修改首页的加入购物车

文件位置：[src/index/index.vue]

找到首页商品列表区域=>购物车图表，左右两列都需要添加`@click`事件

```vue
<image class="carimg" :src="'/static/goodscar.png'" @click="addCar(goods)"></image>
```

```js
import {carStore} from '../../store/car.js'
const cStore = carStore()
import {reactive} from 'vue'
```

```js
// 加入购物车
const addCar = (goods) => { 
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
        goodsImage: goods.goodImag,      
        goodsName: goods.goodsName,       
        specsName: goods.specs[0].specsName,       
        goodsUnit: goods.goodsUnit,      
        price: goods.specs[0].goodsPrice,          
        num: 1,             
        goodsId: goods.goodsId,         
    })
	//加入购物车
    console.log('购物车信息：',carData)
    cStore.addCar(carData)
    uni.showToast({
        title: '已加入购物车',
        icon: 'success'
    })
}
```



##### reactive说明：

reactive 是 Vue 3 的一个函数，需要从 vue 中显式导入才能使用。

**reactive 的作用**

1. **创建响应式对象**：使对象具备响应式特性，当对象属性发生变化时，能够自动触发相关依赖的更新
2. **深层响应式**：不仅根级属性是响应式的，嵌套对象的所有属性也是响应式的
3. **追踪依赖**：当响应式对象的属性被读取或修改时，Vue 会自动追踪这些依赖关系

**在购物车场景中的具体作用**

在这个例子中：

1. **数据绑定**：当我们在详情页中设置了 `carData.goodsName = '商品A'` 时，这个变化会被追踪
2. **状态同步**：当调用 `store.addCar(carData)` 时，整个对象的状态会被完整地传递到 Store 中
3. **动态更新**：如果后续修改了 `carData.num++`，这个变化也会被正确处理

**与普通对象的区别**

```
// 普通对象 - 非响应式 
const normalObj = {  name: 'test',  count: 1 } 
// 修改普通对象不会触发视图更新 
normalObj.count = 2  // 视图不会更新 
// 响应式对象 - 使用reactive 
const reactiveObj = reactive({  name: 'test',  count: 1 }) 
// 修改响应式对象会触发视图更新 
reactiveObj.count = 2  // 视图会自动更新
```

**与 ref 的区别**

- `ref`：用于包装基本数据类型（String, Number, Boolean等），需要通过 `.value` 访问
- `reactive`：用于包装对象类型（Object, Array等），直接访问属性



## 9. `<up-parse>` 组件详解

在详情页中，`<up-parse>` 组件用于展示商品详情的富文本内容（`goodsDesc`），能够正确渲染从后端获取的包含各种 HTML 标签的富文本数据，如段落、列表、图片等，让用户可以看到格式完整的商品描述信息。

### 9.1 实现的功能目的

- **富文本解析**: 解析 HTML 标签内容并在页面上渲染
- **安全过滤**: 对富文本内容进行安全过滤，防止 XSS 攻击
- **样式渲染**: 保持富文本中的样式和格式

### 9.2 基本语法

```vue
<template>
  <up-parse :content="htmlContent"></up-parse>
</template>

<script setup>
import { ref } from 'vue';

const htmlContent = ref('<p style="color:red;">这是一段富文本内容</p>');
</script>
```

### 9.3 在项目中的具体应用

```vue
<!-- 详情页中的商品详情内容 -->
<up-parse :content="goodsDesc"></up-parse>
```

### 9.4 组件属性

```javascript
// 常用属性
props: {
  content: String,      // 要解析的HTML字符串
  domain: String,       // 域名，用于补全相对路径
  lazyLoad: Boolean,    // 是否开启图片懒加载
  loadingImg: String,   // 加载中图片
  errorImg: String,     // 错误图片
  selectable: Boolean,  // 是否可长按复制
  tag: String          // 根节点标签，默认为'div'
}
```

### 9.5 使用示例

```vue
<template>
  <view class="product-detail">
    <!-- 商品详情内容 -->
    <up-parse 
      :content="goodsDesc" 
      :lazyLoad="true"
      :selectable="true"
      domain="https://your-domain.com">
    </up-parse>
  </view>
</template>

<script setup>
import { ref } from 'vue';

// 商品详情富文本内容
const goodsDesc = ref(`
  <div>
    <h2>商品特色</h2>
    <p>这是一款高质量的商品，具有以下特点：</p>
    <ul>
      <li>材质优良</li>
      <li>工艺精湛</li>
      <li>设计独特</li>
    </ul>
    <img src="/static/product-detail.jpg" alt="商品细节">
    <p>欢迎选购！</p>
  </div>
`);
</script>
```

### 9.6 注意事项

- **安全过滤**: 组件会自动过滤 script 等危险标签
- **性能优化**: 支持图片懒加载，提升页面性能
- **样式定制**: 可以通过 CSS 自定义渲染后的样式
- **内容限制**: 避免过大的 HTML 内容影响性能