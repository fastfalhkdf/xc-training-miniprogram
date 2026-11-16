# 确认订单页面结构分析

## 1. 整体布局结构

确认订单页面采用垂直布局，主要分为以下几个部分：
- 地址选择区域：显示收货地址信息
- 商品列表区域：展示待下单的商品列表
- 底部结算区域：包含总价和提交订单按钮

## 2. 地址选择区域

### 组件类型
- `<view>` - 用于布局容器
- `<up-icon>` - uView Plus 图标组件

### 结构代码

```js
//静态数据
const userAddress = {userName:'张三',phone:'13888888888',address:'北京市朝阳区某某街道某某号'}
```

```vue
<view class="address" @click="toAddress()">
    <view>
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
    <up-icon name="arrow-right" color="#c8c9cc"></up-icon>
</view>
```

### 样式代码
```scss
.address {
  display: flex;                    /** 使用弹性布局 */
  justify-content: space-between;   /** 主轴两端对齐 */
  background-color: #fff;           /** 背景色白色 */
  padding: 10px 20px;              /** 内边距 */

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
}
```

## 3. 商品列表区域

### 组件类型
- `<view>` - 用于布局容器
- `<image>` - 用于显示商品图片

### 结构代码
```vue
<view style="padding-bottom: 60rpx;margin-top: 10px;">
  <view class="goods-detail">
    <view class="detail-left">
      <view class="goods-left">
        <image src="/static/logo.png" style="width: 150rpx;height: 140rpx;margin-left: 10px;"></image>
      </view>
      <view class="size">
        <text style="font-size: 25rpx;">名称：商品名称示例</text>
        <text style="font-size: 25rpx;">规格：规格名称示例</text>
        <text class="goods-price">￥99.9件</text>
      </view>
    </view>
    <view class="detail-right">
      <text class="num">x2</text>
    </view>
  </view>
</view>
```

### 样式代码
```scss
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
```

## 4. 底部结算区域

### 组件类型
- `<view>` - 用于布局容器

### 结构代码
```vue
<view class="end">
  <view class="end-left">
    <view>
      总计：<text style="color: #f00;font-weight: bold;">￥ 199.8</text>
    </view>
  </view>
  <view class="end-right" @click="commitBtn">
    提交订单(2)
  </view>
</view>
```

### 样式代码
```scss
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
```

## 5. 交互功能

- **订单数据获取与展示**
- **计算订单的总价格和总数量**

- **提交订单**: 点击提交订单按钮处理订单

### 订单数据获取与展示

与`购物车数据获取与展示`相似

**获取订单数据**

```js
import { orderStore } from '../../store/order.js'
// 获取订单 store 实例
const oStore = orderStore()

import { computed } from 'vue'

//获取订单列表
const orders = computed(() => {
    return oStore.orderList  // 返回订单列表
})
```

**模版中使用**

```vue
<!-- 商品列表区域 -->
<view style="padding-bottom: 60rpx;margin-top: 10px;" v-if="orders.length>0">
    <view class="goods-detail" v-for="(item,index) in orders">
        <view class="detail-left">
            <view class="goods-left">
                <image :src="item.goodsImage" style="width: 150rpx;height: 140rpx;margin-left: 10px;"></image>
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
```

### 计算订单的总价格和总数量

**计算总价格**

```js
// 计算商品的总价
const totalPrice = computed(() => {
  let totalPrice = 0;
  oStore.orderList.map(item => {
    // 如果商品被选中（flag为true），则累加价格（数量 * 单价）
    if(item.flag) {
      totalPrice += item.num * item.price
    }
  })
  return totalPrice;
})
```

**计算总数量**

```js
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
```

### 提交订单

#### 步骤

1. **订单提交**: 将选中的商品和收货信息提交到后端创建订单

2. **状态管理**: 提交成功后清空Store中存储的购物车列表或订单列表数据

3. **页面跳转**: 提交成功后返回上一页面

#### 业务逻辑代码实现

**定义用于发送创建订单的网络请求**

文件位置：[src/api/order.js]

```js
import http from '../common/http.js'

// 下单API - 提交订单到后端服务
export const splaceOrderApi = (parm) => {
  return http.post("/wxapi/order/splaceOrder", parm)
}
```

**点击提交订单按钮**

文件位置：[src/confirm/confirm.vue]

```vue
<view class="end-right" @click="commitBtn">
	提交订单({{totalNum}})
</view>
```

定义`commitBtn`  函数， 调用 `splaceOrderApi()` 函数，传递构建订单对象

```js
import { carStore } from '../../store/car.js'
//获取购物车Store 
const cStore = carStore()
import {splaceOrderApi} from '../../api/order.js'


const commitBtn = async () => {
  // 构建订单数据结构
  let commitParm = {
    openid: uni.getStorageSync('openId'),  //要先登录
    userName: userAddress.userName,
    phone: userAddress.phone,
    address: userAddress.address,
    price: totalPrice.value,
    details: oStore.orderList
  };
  
  // 调用API提交订单
  let res = await splaceOrderApi(commitParm)
  
  // 处理响应结果
  if (res && res.code == 200) {
      // 成功处理
      // 清空相关数据
       // 清空相关数据
      oStore.orderList = [];
	  cStore.carList = [];

      // 显示成功提示
      uni.showToast({
          title: '订单提交成功',
          icon: 'success'
      });

      // 延迟返回上一页
      setTimeout(() => {
          uni.navigateBack();
      }, 1500);
  }
}
```



