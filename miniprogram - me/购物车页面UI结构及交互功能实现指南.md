# 购物车页面结构分析

## 1. 整体布局结构

购物车页面采用垂直布局，主要分为以下几个部分：
- 商品列表区域：展示购物车中的商品列表
- 底部结算区域：包含全选、总价和结算按钮

## 2. 商品列表区域

### 组件类型
- `<view>` - 用于布局容器
- `<image>` - 用于显示商品图片
- `<checkbox>` - 用于选择商品
- `<text>` - 用于显示文字信息

### 关键属性
- `v-for="(item,index) in goods"` - 循环渲染商品列表（已替换为静态数据）
- `:key="index"` - 列表唯一标识
- `:src="item.goodsImage"` - 商品图片路径（已替换为静态路径）
- `:checked="item.flag"` - 商品选中状态（已替换为静态布尔值）

### 结构代码
```vue
<view style="padding-bottom: 60rpx;">
  <view class="goods-detail">
    <view class="detail-left">
      <view class="goods-left">
        <checkbox-group @change="selected($event,item)">
          <label>
            <checkbox checked="false" />
          </label>
        </checkbox-group>
        <image src="/static/logo.png" style="width: 150rpx;height: 140rpx;margin-left: 10px;"></image>
      </view>
      <view class="size">
        <text style="font-size: 25rpx;">名称：尼古拉斯面</text>
        <text style="font-size: 25rpx;">规格：超级无敌大大份</text>
        <text class="goods-price">￥100/份</text>
      </view>
    </view>
    <view class="detail-right">
      <text class="subtract" @click="reduce(item)">-</text>
      <text class="num">2</text>
      <text class="add" @click="add(item)">+</text>
    </view>
  </view>
</view>
```

### 说明
- `v-for` 循环渲染原为动态数据 `goods`，已替换为静态数组
- `:src` 属性原为动态数据 `item.goodsImage`，已替换为静态路径 `/static/goods1.jpg`
- `:checked` 属性原为动态数据 `item.flag`，已替换为静态布尔值 `true`
- `{{item.goodsName}}`、`{{item.specsName}}`、`{{item.price}}`、`{{item.goodsUnit}}` 等原为动态数据，已替换为静态文本
- `{{item.num}}` 原为动态数据，已替换为静态数字 `1`
- `@click` 事件原为动态参数，已替换为通用处理函数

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
```

## 3. 底部结算区域

### 组件类型
- `<view>` - 用于布局容器
- `<checkbox>` - 用于全选功能
- `<text>` - 用于显示文字信息

### 关键属性
- `:checked="allcheck"` - 全选状态（已替换为静态布尔值）
- `@change="selectAlls()"` - 全选事件处理函数
- `@click="confirm()"` - 结算按钮点击事件

### 结构代码
```vue
<view class="end">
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
```

### 说明
- `:checked` 属性原为动态数据 `allcheck`，已替换为静态布尔值 `true`
- `{{totalPrice}}` 原为动态数据，已替换为静态数值 `99.9`
- `{{totalNum}}` 原为动态数据，已替换为静态数字 `1`
- `@click` 事件原为动态参数，已替换为通用处理函数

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

## 4. 交互功能

- **购物车数据获取与展示**
- **实时计算选中商品的总数量和总价**

- **数量调整**: 点击 "+" 或 "-" 按钮调整商品数量
- **全选功能**: 点击全选复选框选择/取消选择所有商品 - （自行实现，提供了实现代码）

- **单选商品**: 点击商品前的复选框选择/取消选择商品 - (自行实现，提供了实现代码)
- **结算功能**: 点击结算按钮跳转到确认订单页面

### 购物车数据获取与展示

#### 步骤与思路

1. **数据获取**: 从 `carStore` 的 `carList` 中获取购物车数据，通过 `computed` 属性返回购物车数据
2. **数据展示**: 在模板中通过 `v-for`、插值表达式等方式展示数据

#### 数据获取

从 `carStore` 的 `carList` 中获取购物车数据，通过 `computed` 属性返回购物车数据

文件位置：[src/car/car.vue]

```js
import { carStore } from '../../store/car.js'
// 获取购物车 store 实例
const store = carStore()
import { computed } from 'vue'
//获取购物车列表
const goods = computed(() => {
    return store.carList  // 返回购物车列表
})
```

**Tips：使用计算属性的优势**

1. **响应式**：当 `store.carList` 或任何商品的 `flag`、`num`、`price` 等属性发生变化时，会自动重新计算
2. **缓存**：只有依赖变化时才重新计算，提高性能
3. **自动更新**：在模板中使用时，会随着数据变化自动更新显示

#### 数据展示

在模板中通过 `v-for`、插值表达式等方式展示数据

文件位置：[src/car/car.vue]

```vue
<!-- v-if ：只有当购物车中有商品时才显示 -->
<view style="padding-bottom: 60rpx;" v-if="goods.length>0">
    <!-- v-for：遍历购物车中的商品 -->
    <view class="goods-detail" v-for="(item,index) in goods" >
        <view class="detail-left">
            <view class="goods-left">
                <checkbox-group @change="selected($event,item)">
                    <label>
                      <!-- 是否选中 -->
		              <checkbox :checked="item.flag" />
                    </label>
                </checkbox-group>
                <!-- 商品图片 -->
                <image :src="item.goodsImage" style="width: 150rpx;height: 140rpx;margin-left: 10px;"></image>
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
```

### 计算选中商品的总数量和总价

使用计算属性实时计算选中商品的总数量和总价

**计算总数量**

```js
//计算总数量
const totalNum = computed(() => {
    let totalNum = 0;
    store.carList.map(item => {
        item.flag ? totalNum += item.num : totalNum += 0;  // 只计算选中的商品
    })
    return totalNum;
})
```

**代码解释：**

`map`函数遍历购物车列表，取出购物车中每一个商品`item`计算

`item.flag ? totalNum += item.num : totalNum += 0;` 这是一个三元运算符，如果商品被选中，累加该商品总数量，如果商品未被选中，不做任何操作

**计算总价格**

```js
//计算总价格
const totalPrice = computed(() => {
    let totalPrice = 0;
    store.carList.map(item => {
        item.flag ? totalPrice += item.num * item.price : totalPrice += 0;  // 只计算选中的商品总价
    })
    return totalPrice;
})
```

**数量和价格展示**

```vue
<view class="end">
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
```

### 数量调整

 点击 "+" 或 "-" 按钮调整商品数量

```vue
<view class="detail-right">
    <!-- 减少商品数量 -->
    <text class="subtract" @click="reduce(item)">-</text>
    <!-- 商品数量 -->
    <text class="num">{{item.num}}</text>
    <!-- 增加商品数量 -->
    <text class="add" @click="add(item)">+</text>
</view>
```

**减少商品**

减少商品的逻辑：如果数量大于1，直接减少；如果商品数量等于1，询问是否删除（弹窗），如果点击确定，删除该商品，如果点击取消则什么也不做

```js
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
```

**增加商品数量**

需要做商品数量上限检查

```js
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
```

### 全选功能

文件位置：[src/car/car.vue]

`@change`复选框选中状态改变的事件，`selectAlls()`该事件触发时要调用的函数

```vue
<checkbox-group @change="selectAlls()">
    <label>
    	<checkbox :checked="allcheck" />全选
    </label>
</checkbox-group>
```

全选/取消全选的逻辑如下：

文件位置：[src/car/car.vue] 

```js
import {ref} from 'vue'

// 全选/取消全选
const allcheck = ref(true)  //是否全选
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
```

### 单选功能

文件位置：[src/car/car.vue]

`@change`复选框选中状态改变的事件，`selected()`该事件触发时要调用的函数

```vue
<view class="goods-left">
    <checkbox-group @change="selected($event,item)">
        <label>
            <!-- 是否选中 -->
            <checkbox :checked="item.flag" />
        </label>
    </checkbox-group>
	<!-- ... -->
</view>
```

单选/取消单选的逻辑如下：

文件位置：[src/car/car.vue]

```js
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
```

### 结算功能

#### 结算功能实现逻辑说明

- 检查是否有选中的商品
- 如果没有选中任何商品，提示用户
- 如果有选中，将选中的商品添加到订单store中
- 跳转到确认订单页面

#### 定义订单Store

文件位置：[src/store/order.js]

```js
import {
    defineStore
} from 'pinia';

export const orderStore = defineStore('orderStore', {
    state: () => ({
        // 存储订单数据
        orderList: []
    }),
    actions: {
        // 单条数据加入订单
        addOrder(carData) {
            //省略....
        },
        // 多条数据加入订单
        addOrderList(list) {
            this.orderList = []
            list.forEach(goods=>{
                this.orderList.push(goods);
            })
        }
    },
});
```

**说明：**

State 状态

- `orderList`: 存储订单列表数据，默认为空数组

Actions 方法

addOrderList(list)

- 功能：批量将商品列表添加到订单
- 逻辑：
  1. 清空现有订单列表
  2. 遍历传入的商品列表
  3. 将每件商品添加到订单列表

#### 模版

文件位置：[src/car/car.vue]

```vue
<view class="end-right" @click="confirm()">
	结算({{totalNum}})
</view>
```

#### 业务逻辑代码

文件位置：[src/car/car.vue]

```js
import {orderStore} from '../../store/order.js'
const oStore = orderStore()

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
  oStore.orderList = selectedGoods
  
  // 跳转到确认订单页面
  uni.navigateTo({
    url: '../confirm/confirm'
  })
}
```













