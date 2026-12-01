<template>
  <view class="my-address-page">
    <!-- 地址列表 -->
    <view class="address-list" v-if="addressList.length > 0">
      <view 
        class="address-item" 
        v-for="(address, index) in addressList" 
        :key="index"
        @click="selectAddress(address)"
        :class="{ 'selectable': fromConfirm }"
      >
        <!-- 默认标签 -->
        <view class="default-tag" v-if="address.status === '1'">默认</view>
        
        <!-- 地址信息 -->
        <view class="address-info">
          <view class="user-info">
            <text class="name">{{address.userName}}</text>
            <text class="phone">{{address.phone}}</text>
          </view>
          <text class="address-text">{{address.address}}</text>
          
          <!-- 选择提示 -->
          <view v-if="fromConfirm" class="select-hint">
            <text>点击选择此地址</text>
          </view>
        </view>
        
        <!-- 操作按钮 -->
        <view class="address-actions" @click.stop>
          <button class="action-btn edit-btn" @click="editAddress(address, index)">
            编辑
          </button>
          <button class="action-btn delete-btn" @click="deleteAddress(address, index)">
            删除
          </button>
        </view>
      </view>
    </view>
    
    <!-- 空状态 -->
    <view v-else class="empty-state">
      <image src="/static/logo.png" class="empty-image"></image>
      <text class="empty-text">暂无收货地址</text>
    </view>
    
    <!-- 添加地址按钮 -->
    <view class="add-address-btn" @click="addAddress">
      <text>+ 新增收货地址</text>
    </view>
    
    <!-- 地址编辑弹窗 -->
    <up-popup v-model:show="showAddressForm" mode="bottom" border-radius="20">
      <view class="address-form">
        <view class="form-header">
          <text class="form-title">{{isEdit ? '编辑地址' : '新增地址'}}</text>
          <up-icon name="close" @click="closeAddressForm"></up-icon>
        </view>
        
        <view class="form-content">
          <view class="form-item">
            <text class="label">收货人</text>
            <input 
              class="input" 
              v-model="addressForm.userName" 
              placeholder="请输入收货人姓名"
            />
          </view>
          
          <view class="form-item">
            <text class="label">手机号</text>
            <input 
              class="input" 
              v-model="addressForm.phone" 
              placeholder="请输入手机号"
              type="number"
            />
          </view>
          
          <view class="form-item">
            <text class="label">详细地址</text>
            <textarea 
              class="textarea" 
              v-model="addressForm.address" 
              placeholder="请输入详细地址"
              maxlength="200"
            />
          </view>
          
          <view class="form-item">
            <text class="label">设为默认</text>
            <switch 
              :checked="addressForm.status === '1'" 
              @change="onDefaultChange"
            />
          </view>
        </view>
        
        <view class="form-actions">
          <button class="cancel-btn" @click="closeAddressForm">取消</button>
          <button class="confirm-btn" @click="saveAddress">保存</button>
        </view>
      </view>
    </up-popup>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onLoad, onShow } from '@dcloudio/uni-app'
import { getAddressListApi, addAddressApi, updateAddressApi, deleteAddressApi } from '../../api/address.js'

const addressList = ref([])
const loading = ref(false)
const showAddressForm = ref(false)
const isEdit = ref(false)
const editIndex = ref(-1)
const fromConfirm = ref(false) // 是否从确认订单页面跳转过来

// 地址表单数据
const addressForm = reactive({
  id: '',
  userName: '',
  phone: '',
  address: '',
  status: '0' // 0-非默认，1-默认
})

// 获取地址列表
const loadAddressList = async () => {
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
    const res = await getAddressListApi({ openid })
    if (res && res.code === 200) {
      addressList.value = res.data || []
    }
  } catch (error) {
    console.error('获取地址列表失败:', error)
    uni.showToast({
      title: '获取地址失败',
      icon: 'none'
    })
  } finally {
    loading.value = false
  }
}

// 选择地址（如果是从其他页面跳转过来的）
const selectAddress = (address) => {
  if (fromConfirm.value) {
    // 从确认订单页面跳转过来，选择地址后返回
    uni.showModal({
      title: '选择地址',
      content: `确定使用此地址：${address.userName} ${address.phone}？`,
      success: (res) => {
        if (res.confirm) {
          // 将选中的地址信息存储到全局存储中
          uni.setStorageSync('selectedAddress', {
            userName: address.userName,
            phone: address.phone,
            address: address.address
          })
          
          uni.navigateBack()
        }
      }
    })
  }
}

// 添加地址
const addAddress = () => {
  isEdit.value = false
  resetAddressForm()
  showAddressForm.value = true
}

// 编辑地址
const editAddress = (address, index) => {
  isEdit.value = true
  editIndex.value = index
  Object.assign(addressForm, address)
  showAddressForm.value = true
}

// 删除地址
const deleteAddress = async (address, index) => {
  uni.showModal({
    title: '确认删除',
    content: '确定要删除这个地址吗？',
    success: async (res) => {
      if (res.confirm) {
        try {
          const result = await deleteAddressApi({ id: address.id })
          if (result && result.code === 200) {
            addressList.value.splice(index, 1)
            uni.showToast({
              title: '删除成功',
              icon: 'success'
            })
          }
        } catch (error) {
          console.error('删除地址失败:', error)
          uni.showToast({
            title: '删除失败',
            icon: 'none'
          })
        }
      }
    }
  })
}

// 关闭地址表单
const closeAddressForm = () => {
  showAddressForm.value = false
  resetAddressForm()
}

// 重置表单
const resetAddressForm = () => {
  Object.assign(addressForm, {
    id: '',
    userName: '',
    phone: '',
    address: '',
    status: '0'
  })
  editIndex.value = -1
}

// 默认地址开关变化
const onDefaultChange = (e) => {
  addressForm.status = e.detail.value ? '1' : '0'
}

// 保存地址
const saveAddress = async () => {
  // 表单验证
  if (!addressForm.userName.trim()) {
    uni.showToast({
      title: '请输入收货人姓名',
      icon: 'none'
    })
    return
  }
  
  if (!addressForm.phone.trim()) {
    uni.showToast({
      title: '请输入手机号',
      icon: 'none'
    })
    return
  }
  
  if (!/^1[3-9]\d{9}$/.test(addressForm.phone)) {
    uni.showToast({
      title: '请输入正确的手机号',
      icon: 'none'
    })
    return
  }
  
  if (!addressForm.address.trim()) {
    uni.showToast({
      title: '请输入详细地址',
      icon: 'none'
    })
    return
  }
  
  const openid = uni.getStorageSync('openId')
  const addressData = {
    ...addressForm,
    openid: openid
  }
  
  try {
    let result
    if (isEdit.value) {
      // 编辑地址
      result = await updateAddressApi(addressData)
    } else {
      // 新增地址
      result = await addAddressApi(addressData)
    }
    
    if (result && result.code === 200) {
      uni.showToast({
        title: isEdit.value ? '编辑成功' : '添加成功',
        icon: 'success'
      })
      closeAddressForm()
      loadAddressList() // 刷新列表
    }
  } catch (error) {
    console.error('保存地址失败:', error)
    uni.showToast({
      title: '保存失败',
      icon: 'none'
    })
  }
}

onLoad((options) => {
  // 检查是否从确认订单页面跳转过来
  if (options && options.from === 'confirm') {
    fromConfirm.value = true
    uni.setNavigationBarTitle({
      title: '选择收货地址'
    })
  }
  
  loadAddressList()
})

onShow(() => {
  // 页面显示时刷新地址列表
  loadAddressList()
})
</script>

<style lang="scss">
.my-address-page {
  background-color: #f5f5f5;
  min-height: 100vh;
  padding-bottom: 120rpx;
}

.address-list {
  padding: 20rpx;
}

.address-item {
  background-color: #fff;
  border-radius: 10rpx;
  padding: 30rpx;
  margin-bottom: 20rpx;
  position: relative;
  
  &.selectable {
    border: 2rpx solid #f3af28;
    
    &:active {
      background-color: #fef7e6;
    }
  }
  
  .default-tag {
    position: absolute;
    top: 20rpx;
    right: 20rpx;
    background-color: #f3af28;
    color: #fff;
    padding: 8rpx 16rpx;
    border-radius: 20rpx;
    font-size: 20rpx;
  }
  
  .address-info {
    margin-bottom: 30rpx;
    
    .user-info {
      display: flex;
      align-items: center;
      margin-bottom: 20rpx;
      
      .name {
        font-size: 32rpx;
        font-weight: bold;
        color: #333;
        margin-right: 30rpx;
      }
      
      .phone {
        font-size: 28rpx;
        color: #666;
      }
    }
    
    .address-text {
      font-size: 28rpx;
      color: #666;
      line-height: 1.5;
    }
    
    .select-hint {
      margin-top: 20rpx;
      
      text {
        font-size: 24rpx;
        color: #f3af28;
        font-weight: bold;
      }
    }
  }
  
  .address-actions {
    display: flex;
    justify-content: flex-end;
    gap: 20rpx;
    
    .action-btn {
      padding: 16rpx 32rpx;
      border-radius: 40rpx;
      font-size: 26rpx;
      border: 1rpx solid #ddd;
      background-color: #fff;
      
      &.edit-btn {
        color: #f3af28;
        border-color: #f3af28;
      }
      
      &.delete-btn {
        color: #f56c6c;
        border-color: #f56c6c;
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
  }
}

.add-address-btn {
  position: fixed;
  bottom: 40rpx;
  left: 40rpx;
  right: 40rpx;
  background-color: #f3af28;
  color: #fff;
  text-align: center;
  padding: 30rpx;
  border-radius: 50rpx;
  font-size: 32rpx;
  font-weight: bold;
}

.address-form {
  padding: 40rpx;
  
  .form-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 40rpx;
    
    .form-title {
      font-size: 36rpx;
      font-weight: bold;
      color: #333;
    }
  }
  
  .form-content {
    .form-item {
      display: flex;
      align-items: center;
      margin-bottom: 40rpx;
      
      .label {
        width: 160rpx;
        font-size: 28rpx;
        color: #333;
      }
      
      .input {
        flex: 1;
        padding: 20rpx;
        border: 1rpx solid #e5e5e5;
        border-radius: 8rpx;
        font-size: 28rpx;
      }
      
      .textarea {
        flex: 1;
        padding: 20rpx;
        border: 1rpx solid #e5e5e5;
        border-radius: 8rpx;
        font-size: 28rpx;
        height: 120rpx;
      }
    }
  }
  
  .form-actions {
    display: flex;
    gap: 20rpx;
    margin-top: 40rpx;
    
    .cancel-btn,
    .confirm-btn {
      flex: 1;
      padding: 30rpx;
      border-radius: 50rpx;
      font-size: 32rpx;
      border: none;
    }
    
    .cancel-btn {
      background-color: #f5f5f5;
      color: #666;
    }
    
    .confirm-btn {
      background-color: #f3af28;
      color: #fff;
    }
  }
}
</style>