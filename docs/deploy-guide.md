# 📖 商超便利店数字化方案 - 完整部署指南

## 🚀 快速部署

### 环境要求
- Linux / macOS / Windows
- Docker 20.10+
- Docker Compose 2.0+
- 最低配置：2核4G，推荐4核8G

### 一键启动全部服务

```bash
# 1. 进入项目目录
cd /apps/supermarket-digitalization

# 2. 执行一键部署脚本
./deploy.sh

# 或者手动执行
cd compose
docker compose -f all-in-one.yml up -d
```

---

## 📋 分步部署指南

### 第一步：启动核心业务系统

```bash
cd compose

# 启动 Odoo + PostgreSQL + Redis
docker compose -f core.yml up -d
```

**访问地址**: http://localhost:10300

#### Odoo 初始化设置

1. 首次访问会进入数据库初始化页面
2. 填写数据库信息：
   - 主机名: `db`
   - 数据库: `odoo` (新建)
   - 用户名: `admin`
   - 密码: `admin123`
3. 点击「创建数据库」

#### Odoo 必装应用清单

| 应用 | 英文名称 | 用途 |
|------|---------|------|
| 销售 | Sales | 销售订单管理 |
| POS 收银 | Point of Sale | 线下收银系统 |
| 库存 | Inventory | 进销存、库存盘点 |
| 采购 | Purchase | 供应商、采购订单 |
| 会员 | Contacts + CRM | 会员管理、积分 |
| 会计 | Invoicing | 财务记账 |
| 电商 | eCommerce | 线上商城 |
| 营销 | Marketing | 优惠券、促销活动 |

**安装方式**:
1. 登录 Odoo 后台
2. 点击左上角「应用」菜单
3. 搜索上述应用名称
4. 点击「安装」

---

### 第二步：启动数据分析系统

```bash
cd compose
docker compose -f analytics.yml up -d
```

**访问地址**: http://localhost:10302

#### Metabase 初始化

1. 首次访问按照向导设置管理员账号
2. 连接数据源：
   - 数据库类型: PostgreSQL
   - 主机: `db`
   - 端口: `5432`
   - 数据库名: `odoo`
   - 用户名: `odoo`
   - 密码: `odoo123`
3. 开始探索数据，创建销售报表、库存分析

---

### 第三步：小程序部署

#### 开发环境

```bash
# 安装 HBuilderX 或使用 VS Code + uni-app 插件
# 打开 miniprogram 目录

# H5 预览
npm run dev:h5

# 微信小程序预览
npm run dev:mp-weixin
```

#### 生产部署

详见 [小程序文档](../miniprogram/README.md)

---

## 🔌 钉钉/企业微信对接

### 方式一：Odoo 原生集成

#### 钉钉对接

1. **创建钉钉应用**
   - 登录 [钉钉开放平台](https://open-dev.dingtalk.com/)
   - 创建企业内部应用
   - 获取 `AgentId`、`AppKey`、`AppSecret`

2. **配置钉钉回调**
   - 回调地址: `http://your-odoo-url:10300/dingtalk/callback`
   - 订阅事件: 用户变更、部门变更、审批事件

3. **Odoo 配置**
   - 安装「钉钉集成」模块
   - 填入应用凭证
   - 测试连接

4. **同步组织架构**
   - 一键同步部门、员工
   - 自动创建 Odoo 用户

#### 企业微信对接

类似钉钉流程：
1. 企业微信管理后台创建应用
2. 配置 `corpid`、`corpsecret`
3. 配置回调 URL
4. Odoo 安装企业微信模块

### 方式二：自建中间件（推荐）

项目包含轻量级对接中间件，位于 `backend/` 目录。

```bash
cd backend
docker compose up -d
```

功能：
- ✅ 组织架构双向同步
- ✅ 消息推送（审批、订单通知）
- ✅ 单点登录（免密登录 Odoo）
- ✅ 审批流打通

---

## 📊 服务清单与端口

| 服务 | 端口 | 内网地址 | 默认账号 | 默认密码 |
|------|------|---------|---------|---------|
| Odoo 收银后台 | 10300 | http://odoo:8069 | admin | admin123 |
| Metabase 数据 | 10302 | http://metabase:3000 | - | 首次设置 |
| Prometheus | 10303 | http://prometheus:9090 | - | - |
| Grafana | 10304 | http://grafana:3000 | admin | admin123 |
| PostgreSQL | 5432 | db:5432 | odoo | odoo123 |
| Redis | 6379 | redis:6379 | - | - |

---

## 🔧 常用运维命令

### 查看服务状态
```bash
docker compose -f all-in-one.yml ps
```

### 查看日志
```bash
# 所有服务
docker compose -f all-in-one.yml logs -f

# 单个服务
docker compose -f all-in-one.yml logs -f odoo
```

### 停止/重启服务
```bash
# 停止
docker compose -f all-in-one.yml stop

# 重启
docker compose -f all-in-one.yml restart

# 删除（保留数据）
docker compose -f all-in-one.yml down
```

### 数据备份
```bash
# 备份数据库
docker exec supermarket-db pg_dump -U odoo odoo > backup_$(date +%Y%m%d).sql

# 备份 Odoo 数据
docker run --rm -v odoo-web-data:/data -v $(pwd):/backup alpine tar czf /backup/odoo_data.tar.gz /data
```

---

## 🚨 常见问题

### Q: Odoo 启动很慢？
A: 首次启动需要初始化数据库，约需3-5分钟，后续启动约30秒。

### Q: 无法访问页面？
A: 检查端口是否被占用，确认防火墙已开放对应端口。

### Q: 数据库连接失败？
A: 检查 PostgreSQL 容器是否正常运行，确认密码配置正确。

### Q: 小程序如何对接 Odoo？
A: Odoo 需安装 REST API 模块，小程序配置 API 地址即可。

---

## 📞 技术支持

如遇到问题，可通过以下方式排查：
1. 查看各服务日志
2. 检查容器健康状态：`docker ps`
3. 查阅 Odoo / Metabase 官方文档