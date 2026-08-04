# 命盘职业顾问 Career Command Center

![Python](https://img.shields.io/badge/Python-3.10-3776AB?logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-3.x-000000?logo=flask&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-3-003B57?logo=sqlite&logoColor=white)
![DeepSeek](https://img.shields.io/badge/AI-DeepSeek-4D6BFE)
![License](https://img.shields.io/badge/license-MIT-97CA00)

> **用命盘生成职业方向假设，用真实岗位和简历证据验证求职决策**

> **🎨 在线作品集：https://spoonkeeper.github.io/mingpan-career/**

一个面向应届生与 1-3 年求职者的 AI 职业指挥中心：从认识自己、确认方向、核验岗位，到生成投递先行语和沉淀求职知识。

**我的角色**：产品设计 · 需求拆解 · AI 协作开发 · 验证与迭代
**技术栈**：Python · Flask · SQLite · 原生前端 · DeepSeek API · GLM 多模态 OCR

![今日总览](assets/screenshots/00-overview.png)

## 为什么做

求职推荐只回答"有什么岗位"，没有回答"什么岗位适合我"：

- 岗位数量多，但推荐依赖浏览/投递行为，不理解求职者的特质与方向
- 应届生缺少方向感，投递变成"广撒网"
- 简历、JD、面试准备、投递记录彼此割裂

**我的产品假设**：先建立可解释的个人画像（命盘作入口），再用真实岗位逐条验证——命盘只负责生成方向假设，岗位 JD、来源链接、简历证据才是决策依据。

## 产品流程（六步闭环）

```
建立命盘 → 上传简历 → 校准方向 → 核验岗位 → 深度分析 → 投递沉淀
```

| 步骤 | 说明 |
|------|------|
| 建立命盘 | 出生信息 → 四柱/日主/用神/忌神（含真太阳时校正） |
| 上传简历 | AI 深度拆解：基本信息/技能/经历亮点/特质/方向偏好 |
| 校准方向 | 命盘推荐 + 简历偏好 + 用户自定义关键词，共同决定搜索范围 |
| 核验岗位 | 实习僧 + BOSS 直聘双源检索，逐条核验详情页、时效过滤（14 天内） |
| 深度分析 | JD 与证据分即时展示，AI 异步生成优势/风险/面试策略/投递先行语 |
| 投递沉淀 | 标记已投递、保存记录，对话与简历信息沉淀进知识库 |

## 核心设计决策

1. **岗位来源必须可核验**——只显示已核验的原始详情页，无法核验的平台只标注"关键词搜索"
2. **评分从"命盘分"升级为"证据分"**——方向匹配/简历证据/来源核验/时效/城市/命盘子项共同构成，列表与详情同一口径
3. **详情拆成"即时 + 异步"**——JD 先显示，AI 分析后台加载，不卡等待
4. **知识库是用户可见资产**——可浏览、分类、删除；换简历时旧档案归档

## AI 协作方式

人定方向，AI 做结构化执行与验证：严格 JSON 输出 + 失败降级规则引擎、不可信内容定界符隔离、每次迭代代码审查/安全审查/端到端验证闭环。

## 项目数据

- 56 个后端 API · 12 张数据表 · 10 个功能引擎模块
- 34 家头部公司校招官网白名单 · 15+ 测试用例 · 8 项 AI 能力

## 快速开始（本地运行）

```bash
# 需要 Python 3.10+
pip install -r requirements.txt
# 配置 DeepSeek API Key（环境变量）
set DEEPSEEK_API_KEY=sk-xxx
python app.py
# 打开 http://127.0.0.1:5066
```

## 目录结构

```text
career-command-center/
├── app.py                 # Flask 主应用（56 个 API）
├── engines/               # 10 个功能引擎（排盘/运势/画像/岗位/AI/简历/知识库/OCR）
├── database.py            # SQLite 数据层（12 张表）
├── static/                # 前端（原生 JS + iOS 风格 CSS）
├── templates/             # 单页模板
├── portfolio-case/        # 本作品集（网页版）
└── github-pages/          # GitHub Pages 部署目录（本仓库根）
```

> 本项目为个人求职指挥中心原型，本地运行；命盘结论为方向假设，不替代真实岗位要求与个人决策。
