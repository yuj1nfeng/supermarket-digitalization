#!/bin/bash
# ==========================================
# 商超便利店数字化转型方案 - 一键部署脚本
# ==========================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}"
echo "  🏪 商超便利店数字化转型方案"
echo "  =============================="
echo -e "${NC}"

# 步骤1: 检查 Docker 环境
echo -e "${YELLOW}[1/6] 检查 Docker 环境...${NC}"
if ! command -v docker &> /dev/null; then
    echo -e "${RED}错误: Docker 未安装，请先安装 Docker${NC}"
    exit 1
fi
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo -e "${RED}错误: Docker Compose 未安装${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Docker 环境检查通过${NC}"

# 步骤2: 清理旧容器
echo -e "${YELLOW}[2/6] 清理旧容器...${NC}"
cd compose
docker compose -f all-in-one.yml down 2>/dev/null || true
echo -e "${GREEN}✓ 环境清理完成${NC}"

# 步骤3: 创建必需目录
echo -e "${YELLOW}[3/6] 创建数据目录...${NC}"
mkdir -p ../addons ../config
echo -e "${GREEN}✓ 目录创建完成${NC}"

# 步骤4: 启动所有服务
echo -e "${YELLOW}[4/6] 启动所有服务（后台运行）...${NC}"
docker compose -f all-in-one.yml up -d
echo -e "${GREEN}✓ 服务启动中...${NC}"

# 步骤5: 等待服务就绪
echo -e "${YELLOW}[5/6] 等待服务就绪（约2-3分钟）...${NC}"
sleep 10

echo ""
echo -e "${GREEN}🎉 部署完成！服务正在启动中...${NC}"
echo ""
echo "  访问地址清单："
echo "  =============================="
echo "  🛒 Odoo 收银后台:   http://localhost:10300"
echo "     默认账号: admin / admin123"
echo ""
echo "  📊 Metabase 数据:   http://localhost:10302"
echo "     首次访问自行设置账号"
echo ""
echo "  📈 Prometheus:      http://localhost:10303"
echo "  📊 Grafana:         http://localhost:10304"
echo "     默认账号: admin / admin123"
echo "  =============================="
echo ""
echo -e "${YELLOW}💡 提示: 首次启动 Odoo 需要初始化数据库，请耐心等待${NC}"
echo -e "${YELLOW}💡 查看服务状态: docker compose -f all-in-one.yml logs -f${NC}"
echo ""