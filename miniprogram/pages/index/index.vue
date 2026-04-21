<template>
  <view class="container">
    <!-- 搜索栏 -->
    <view class="search-bar">
      <input class="search-input" placeholder="搜索商品..." v-model="keyword" />
    </view>

    <!-- 轮播图 -->
    <swiper class="banner" indicator-dots autoplay interval="3000" duration="500">
      <swiper-item v-for="(item, index) in banners" :key="index">
        <view class="banner-item" :style="{background: item.color}">
          <text class="banner-text">{{ item.title }}</text>
        </view>
      </swiper-item>
    </swiper>

    <!-- 分类导航 -->
    <view class="category-nav">
      <view class="category-item" v-for="(item, index) in categories" :key="index" @click="selectCategory(index)">
        <view class="category-icon" :class="{active: activeCategory === index}">{{ item.icon }}</view>
        <text class="category-name">{{ item.name }}</text>
      </view>
    </view>

    <!-- 商品列表 -->
    <view class="product-list">
      <view class="section-title">
        <text class="title">热门商品</text>
        <text class="more">更多 ></text>
      </view>
      
      <view class="product-grid">
        <view class="product-card" v-for="(item, index) in products" :key="index">
          <view class="product-image" :style="{background: item.color}">
            <text class="product-emoji">{{ item.emoji }}</text>
          </view>
          <view class="product-info">
            <text class="product-name">{{ item.name }}</text>
            <view class="product-bottom">
              <text class="product-price">¥{{ item.price }}</text>
              <view class="add-cart" @click="addToCart(item)">+</view>
            </view>
          </view>
        </view>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      keyword: '',
      activeCategory: 0,
      banners: [
        { title: '新用户立减20元', color: 'linear-gradient(135deg, #FF6B35, #FF8E53)' },
        { title: '满99元免配送费', color: 'linear-gradient(135deg, #4CAF50, #8BC34A)' },
        { title: '会员专享88折', color: 'linear-gradient(135deg, #2196F3, #03A9F4)' }
      ],
      categories: [
        { name: '全部', icon: '🏪' },
        { name: '饮料', icon: '🥤' },
        { name: '零食', icon: '🍪' },
        { name: '生鲜', icon: '🥬' },
        { name: '日用', icon: '🧴' },
        { name: '酒水', icon: '🍺' }
      ],
      products: [
        { id: 1, name: '可口可乐 500ml', price: 3.5, emoji: '🥤', color: '#FFEBEE' },
        { id: 2, name: '乐事薯片 原味', price: 8.9, emoji: '🍟', color: '#FFF3E0' },
        { id: 3, name: '农夫山泉 550ml', price: 2.0, emoji: '💧', color: '#E3F2FD' },
        { id: 4, name: '奥利奥饼干', price: 12.5, emoji: '🍪', color: '#F3E5F5' },
        { id: 5, name: '伊利纯牛奶 250ml', price: 3.8, emoji: '🥛', color: '#E8F5E9' },
        { id: 6, name: '康师傅方便面', price: 4.5, emoji: '🍜', color: '#FFF8E1' }
      ],
      cart: []
    }
  },
  methods: {
    selectCategory(index) {
      this.activeCategory = index
      uni.showToast({
        title: '切换分类: ' + this.categories[index].name,
        icon: 'none'
      })
    },
    addToCart(item) {
      this.cart.push(item)
      uni.showToast({
        title: '已加入购物车',
        icon: 'success'
      })
    }
  }
}
</script>

<style scoped>
.container {
  min-height: 100vh;
  background: #f5f5f5;
  padding-bottom: 120rpx;
}

.search-bar {
  padding: 20rpx;
  background: #FF6B35;
}

.search-input {
  background: white;
  border-radius: 40rpx;
  padding: 20rpx 30rpx;
  font-size: 28rpx;
}

.banner {
  height: 280rpx;
  margin: 20rpx;
  border-radius: 16rpx;
  overflow: hidden;
}

.banner-item {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.banner-text {
  color: white;
  font-size: 36rpx;
  font-weight: bold;
}

.category-nav {
  display: flex;
  background: white;
  padding: 20rpx;
  margin-bottom: 20rpx;
  overflow-x: auto;
}

.category-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-right: 30rpx;
  min-width: 100rpx;
}

.category-icon {
  width: 100rpx;
  height: 100rpx;
  border-radius: 50%;
  background: #f5f5f5;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 40rpx;
  margin-bottom: 10rpx;
  transition: all 0.3s;
}

.category-icon.active {
  background: #FF6B35;
  transform: scale(1.1);
}

.category-name {
  font-size: 24rpx;
  color: #666;
}

.product-list {
  padding: 0 20rpx;
}

.section-title {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20rpx;
}

.title {
  font-size: 32rpx;
  font-weight: bold;
  color: #333;
}

.more {
  font-size: 24rpx;
  color: #999;
}

.product-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 20rpx;
}

.product-card {
  background: white;
  border-radius: 16rpx;
  overflow: hidden;
}

.product-image {
  height: 200rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.product-emoji {
  font-size: 80rpx;
}

.product-info {
  padding: 20rpx;
}

.product-name {
  font-size: 28rpx;
  color: #333;
  display: block;
  margin-bottom: 15rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.product-price {
  font-size: 32rpx;
  font-weight: bold;
  color: #FF6B35;
}

.add-cart {
  width: 50rpx;
  height: 50rpx;
  background: #FF6B35;
  border-radius: 50%;
  color: white;
  font-size: 36rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}
</style>