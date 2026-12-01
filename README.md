# xc-training-miniprogram · 微信点餐小程序（实训项目）

小程序下单 + Spring Boot 后台 + Vue 管理端的完整点餐系统。

## 组成

| 目录 | 说明 | 技术栈 | 端口 |
|---|---|---|---|
| `miniprogram/` | 微信小程序端 | uni-app · Vue 3 · Vite · uview-plus · Pinia | — |
| `backend/` | 业务后台 | Spring Boot 3.0.2 · Java 17 · MyBatis-Plus · MySQL | 8081 |
| `admin/` | 商家管理后台（基于 vue-admin-template 4.4 改造） | Vue 2 · Element UI · vue-cli | 9528 |
| `miniprogram-demo/` | uni-app 默认脚手架示例页，未参与业务 | uni-app | — |
| `docs/` | 开发文档 | — | — |

## 目录结构

```text
xc-training-miniprogram/
├── backend/
│   ├── order_system.sql        建库脚本
│   └── src/main/               控制器 / 服务 / 实体 / Mapper / 配置
├── miniprogram/
│   ├── src/                    小程序源码（构建入口）
│   │   ├── pages/              首页、分类、购物车、详情、确认订单、我的、订单、收藏、地址
│   │   ├── api/                接口封装（home / category / goods / order / user / address / collect / comment）
│   │   ├── common/http.js      请求封装与接口基址
│   │   ├── store/              Pinia：购物车、订单、用户
│   │   ├── manifest.json、pages.json、App.vue、main.js
│   └── package.json、vite.config.js   构建配置
├── admin/                      管理端（Vue CLI 工程）
├── miniprogram-demo/           uni-app 默认示例（Hello 页面）
├── docs/
│   ├── 小程序/                 功能实现总结、页面 UI 与交互指南、微信支付方案、后端接口文档02.md
│   ├── 管理端/                 Vue Admin Template 改造方案、菜品分类增删改查指南
│   └── 后端运行项目指南.docx
├── .gitignore
└── README.md
```

## 运行

### 1. 后台

```bash
mysql -uroot -p < backend/order_system.sql
# 修改 backend/src/main/resources/application.yml 中的数据库账号密码
cd backend && mvn spring-boot-run        # http://localhost:8081
```

### 2. 小程序

```bash
cd miniprogram && npm install && npm run dev:mp-weixin
```

用微信开发者工具导入 `miniprogram/dist/dev/mp-weixin`。

- 接口基址在 `miniprogram/src/common/http.js`，默认 `http://localhost:8081`
- 真机预览需把 `localhost` 换成电脑的局域网 IP，并在小程序后台配置合法域名或关闭域名校验

### 3. 管理端

```bash
cd admin && npm install && npm run dev    # http://localhost:9528，/api 代理到 8081
```

## 微信配置

- **AppID**：`wxdebb8f0db1051eb9`，写在 `miniprogram/manifest.json` 的 `mp-weixin` 段。
- **AppSecret**：出于安全考虑已从 `backend/src/main/resources/application.yml` 移除，改为读取环境变量 `WECHAT_APP_SECRET`。请在微信公众平台自行填写，**不要把真实值提交到仓库**。
- 登录流程：小程序 `wx.login` → 后台 code2session 换取 openid。

> **注意**：`miniprogram/src/manifest.json` 中的 `appid` 为空，与根目录 `miniprogram/manifest.json` 不一致；历史构建产物 `dist/dev/mp-weixin/project.config.json` 中的 appid 是有值的。若重新构建后 AppID 丢失，请把 AppID 补进 `src/manifest.json` 的 `mp-weixin` 段。
>
> `miniprogram/` 根目录下的 `App.uvue`、`main.uts`、`pages/` 等为 uni-app x 脚手架残留文件，实际业务源码在 `miniprogram/src/`。
