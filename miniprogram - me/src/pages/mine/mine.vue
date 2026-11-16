<template>
    <view>
        <!--用户信息区-->
        <view>
            <button class="avatar-wrapper" open-type="chooseAvatar" @chooseavatar="onChooseavatar">
                    <image :src="uStore.avatarUrl" class="uimage"></image>
            </button>
            <input id="nickname-input" type="nickname" class="nickname-input"
                      placeholder="点击选择头像和昵称" v-model="uStore.nickName" @blur="onNickName"/>
        </view>
        <!--功能入口区-->
        <view class="u-m-t-20">
            <!-- 功能入口内容将在下方组合展示 -->
            <up-cell-group>
                <!-- 单元格组件 -->
                <up-cell icon="order" title="我的订单" is-link @click="toMyOrder"></up-cell>
                <up-cell icon="star" title="我的收藏" is-link @click="toMyCollect"></up-cell>
                <up-cell icon="map" title="我的地址" is-link @click="toMyAddress"></up-cell>
            </up-cell-group>
        </view>
    </view>
</template>

<script setup>
    import { onShow } from '@dcloudio/uni-app';
    import { userLogin,uploadImageApi,saveOrUpdateApi } from '../../api/user';
	import { userStore } from '../../store/user';
	
	const uStore = userStore()
    
    //当用户选择完图片之后，调用该函数
    const onChooseavatar = (e) => {
        console.log("=====>",e.detail.avatarUrl)//图片的临时路径
		uploadImageApi({
	        url: "/api/upload/uploadImage",
	        filePath: e.detail.avatarUrl
	    }).then(res => {
	        //图片上传成功，保存到数据库
	        let result = JSON.parse(res)
	        console.log("返回的图片url",result)
			
			//1.（新增这部分代码）调用 saveOrUpdateApi 接口 
			saveOrUpdateApi({                   
			    openid: uni.getStorageSync('openId'),
			    avatarUrl: result.data,            // 上传后得到的服务器路径
			}).then(res => {
				//1. （新增这部分代码）更新状态
				uStore.setAvatarUrl(result.data)  
				//2. （新增这部分代码）更新本地缓存
				uni.setStorageSync('avatarUrl',result.data )
			    console.log('保存到数据库===>',res)
			})
	    })
    }
	
	// 失焦事件处理函数
	const onNickName = (e) => {
	  console.log('失焦事件触发', e);
	  
	  // 4.获取最新的昵称值（通过 v-model 已自动更新到 uStore.nickName）
	  const newNickname = uStore.nickName;
	  
	  // 5. 验证昵称有效性
	  if(newNickname && newNickname.trim()) {
	    // 6. 如果有效，则调用 API 保存到服务器
	    saveOrUpdateApi({
	      openid: uni.getStorageSync('openId'),  // 获取用户唯一标识
	      nickName: newNickname,                 // 使用最新的昵称值
	    }).then(apiRes => {
	      console.log('昵称保存成功');      
	      // 7. 保存成功后更新本地缓存
	      uni.setStorageSync('nickName', newNickname);
	    }).catch(error => {
	      console.error('昵称保存失败', error);
	    })
	  } else {
	    console.log('昵称为空，无需保存');
	  }
	}
	
	// 页面跳转函数
	const toMyOrder = () => {
	  uni.navigateTo({
	    url: '../myOrder/myOrder'
	  })
	}
	
	const toMyCollect = () => {
	  uni.navigateTo({
	    url: '../myCollect/myCollect'
	  })
	}
	
	const toMyAddress = () => {
	  uni.navigateTo({
	    url: '../myAddress/myAddress'
	  })
	}
	
	
    //生命周期函数，每次页面显示时该函数会自动被调用
    onShow(()=>{
		//如果Store中没有头像状态数据，则从本地缓存中恢复
		if(!uStore.avatarUrl){
		    const avatarUrl = uni.getStorageSync("avatarUrl")
		    uStore.setAvatarUrl(avatarUrl)
		}
		
		if(!uStore.nickName){
		        const nickName = uni.getStorageSync("nickName")
		        uStore.nickName = nickName
		    }
        userLogin()
    })
</script>

<style>
    /* 用户信息区域样式 */
    .userinfo {
      /* 用户信息区域上下边距30rpx */
      margin: 30rpx 0rpx;
    }
    
    /* 容器样式 */
    .container {
      /* 内容居中对齐 */
      justify-content: center;
    }
    
    /* 图片容器样式 */
    .img-container {
      /* 使用flex布局 */
      display: flex;
      /* 水平居中对齐 */
      justify-content: center;
      /* 垂直居中对齐 */
      align-items: center;
    }
    
    /* 页面背景颜色设置为浅灰色 */
    page {
      background-color: #ededed;
    }
    
    /* 头像样式 */
    .uimage {
      /* 头像高度设置为50px */
      height: 50px;
      /* 头像宽度设置为50px */
      width: 50px;
      /* 边框圆角设置为50%，形成圆形 */
      border-radius: 50%;
      /* 头像上下外边距5px，左右外边距0 */
      margin: 5px 0px;
    }
    
    /* 头像包装器样式 */
    .avatar-wrapper {
      /* 按钮基础样式，保持原有外观 */
      background: none;
      border: none;
      padding: 0;
    }
    
    /* 昵称输入框样式 */
    .nickname-input {
      /* 文本居中对齐 */
      text-align: center;
      /* 上边距4rpx */
      margin-top: 4rpx;
    }
    
    /* WeUI输入框样式 */
    .weui-input {
      /* 继承父级样式 */
      width: 100%;
      /* 输入框内边距 */
      padding: 10rpx;
      /* 边框设置 */
      border: none;
      /* 背景透明 */
      background: transparent;
      /* 字体大小 */
      font-size: 32rpx;
    }
    
    /* 功能区域上边距20 */
    .u-m-t-20 {
      /* 上边距20单位 */
      margin-top: 20rpx;
    }
    
    /* 用户盒子样式 */
    .user-box {
      /* 用户信息区域背景颜色设置为白色 */
      background-color: #fff;
    }
</style>