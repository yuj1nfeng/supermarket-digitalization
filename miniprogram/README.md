# 📱 商超便利店微信小程序

基于 uni-app 开发的商超便利店小程序，支持在线下单、会员积分、优惠券等功能。

## ✨ 功能特性

| 功能 | 状态 |
|------|------|
| 🔍 商品搜索 | ✅ |
| 🛒 购物车 | ✅ |
| 📦 在线下单 | ✅ |
| 👤 会员中心 | ✅ |
| 💰 积分查询 | ✅ |
| 🎟️ 优惠券 | ✅ |
| 📋 订单查询 | ✅ |
| 📍 门店自提/配送 | ✅ |

## 🚀 快速开始

### 方式一：H5 预览（无需微信账号）
```bash
# 进入小程序目录
cd miniprogram

# 安装依赖
npm install

# 启动 H5 开发服务
npm run dev:h5
```

### 方式二：微信小程序
```bash
# 编译为微信小程序
npm run dev:mp-weixin

# 然后用微信开发者工具打开 dist/dev/mp-weixin 目录
```

## 📁 目录结构

```
miniprogram/
├── pages/
│   ├── index/         # 首页（商品列表）
│   ├── cart/          # 购物车
│   ├── mine/          # 会员中心
│   └── order/         # 订单列表
├── components/        # 公共组件
├── static/            # 静态资源
├── utils/             # 工具函数
├── pages.json         # 页面配置
└── manifest.json      # 应用配置
```

## 🔌 API 对接

小程序后端接口对接 Odoo ERP：

| 接口 | 说明 |
|------|------|
| `/api/products` | 商品列表 |
| `/api/cart` | 购物车操作 |
| `/api/orders` | 订单创建/查询 |
| `/api/member` | 会员信息 |

### 对接方式

修改 `utils/api.js` 中的 API 地址：
```javascript
const BASE_URL = 'http://your-odoo-server:10300'
```

## 🎨 页面预览

### 首页
- 轮播图广告位
- 商品分类导航
- 热门商品列表
- 一键加入购物车

### 购物车
- 商品数量调整
- 价格自动计算
- 结算下单

### 会员中心
- 会员等级显示
- 积分余额
- 优惠券列表
- 订单入口

## 📦 部署上线

### H5 部署
```bash
# 构建生产版本
npm run build:h5

# dist/build/h5 目录上传到服务器
```

### 微信小程序
```bash
# 构建生产版本
npm run build:mp-weixin

# 微信开发者工具上传代码
```

## 🔧 技术栈

- **框架**: uni-app (Vue 3)
- **UI**: uView UI
- **后端**: Odoo 17 REST API
- **状态管理**: Pinia

## 📄 相关文档

- [uni-app 官方文档](https://uniapp.dcloud.io/)
- [Odoo API 文档](../docs/odoo-api.md)
- [完整部署指南](../docs/deploy-guide.md)