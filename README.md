# 客户购物行为分析

本项目使用 **Pandas、MySQL 和 Power BI**，完成客户购物行为数据的清洗、分析和可视化。

项目参考 [Customer Trends Data Analysis — SQL, Python and Power BI](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI)，并重新完成了数据预处理、SQL 查询和中文 Power BI 仪表板设计。

## 项目目标

- 使用 Pandas 检查和清洗原始数据。
- 创建年龄组、购买频率天数等分析字段。
- 使用 MySQL 分析客户、商品、订阅和折扣情况。
- 使用 Power BI 制作交互式中文仪表板。
- 完整练习数据分析项目的工作流程。

## 使用工具

- Python
- Pandas
- Jupyter Notebook
- MySQL 8.0
- Navicat
- Power BI Desktop
- VSCode
- Git 和 GitHub

## 项目流程

```text
原始 CSV 数据
    ↓
Pandas 数据检查与清洗
    ↓
生成清洗后的 CSV
    ↓
通过 Navicat 导入 MySQL
    ↓
使用 SQL 回答业务问题
    ↓
使用 Power BI 制作仪表板
```

## 项目结构

```text
customer-trends-project/
├── 01_data_preparation.ipynb
├── customer_shopping_behavior.csv
├── data/
│   └── processed/
│       └── customer_cleaned.csv
├── sql/
│   └── 02_customer_analysis.sql
├── customer_behavior_dashboard.pbix
├── Business Problem  Document.pdf
├── requirements.txt
├── .gitignore
├── LICENSE
└── README.md
```

## 数据预处理

数据预处理在 `01_data_preparation.ipynb` 中完成，主要包括：

1. 读取原始客户购物数据。
2. 检查数据行列数、字段类型和基本统计信息。
3. 检查缺失值和重复值。
4. 使用商品类别的评分中位数填补缺失评分。
5. 将字段名称统一为小写的 `snake_case` 格式。
6. 将消费金额字段重命名为 `purchase_amount`。
7. 根据年龄创建 `age_group` 字段。
8. 将购买频率转换为 `purchase_frequency_days`。
9. 删除重复表达折扣信息的字段。
10. 将清洗结果保存为 `data/processed/customer_cleaned.csv`。

## SQL 分析

`sql/02_customer_analysis.sql` 包含以下业务分析：

1. 不同性别客户的总消费金额和平均消费金额。
2. 消费金额高于整体平均值的订阅客户。
3. 平均评分最高的五种商品。
4. Standard 与 Express 配送方式的平均消费差异。
5. 订阅客户是否比非订阅客户消费更多。
6. 哪些商品的销售最依赖折扣。
7. 客户忠诚度分层。
8. 每个商品类别中购买数量最多的三种商品。
9. 历史购买次数与订阅率的关系。
10. 不同年龄组的销售收入贡献。

查询中使用了：

- 聚合函数
- `GROUP BY`
- 子查询
- `CASE WHEN`
- 公用表表达式（CTE）
- 窗口函数

## Power BI 仪表板

Power BI 仪表板文件为：

```text
customer_behavior_dashboard.pbix
```

仪表板主要包含：

- 经营总览
- 客户分析
- 商品与销售分析

可视化内容包括销售额、订单数、客户类型、商品类别、折扣、订阅和购买频率等指标。

## 本地运行方法

### 1. 安装 Python 依赖

在项目根目录运行：

```powershell
python -m pip install -r requirements.txt
```

### 2. 运行数据预处理

使用 VSCode 打开：

```text
01_data_preparation.ipynb
```

依次运行所有单元格，生成：

```text
data/processed/customer_cleaned.csv
```

### 3. 导入 MySQL

在 Navicat 中创建数据库：

```sql
CREATE DATABASE IF NOT EXISTS customer_behavior
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
```

然后将 `data/processed/customer_cleaned.csv` 导入数据库，并将数据表命名为：

```text
customer
```

### 4. 执行 SQL 查询

在 Navicat 中选择 `customer_behavior` 数据库，然后运行：

```text
sql/02_customer_analysis.sql
```

### 5. 查看 Power BI 仪表板

使用 Power BI Desktop 打开：

```text
customer_behavior_dashboard.pbix
```

如果数据源地址与本机环境不同，需要在 Power BI 中重新配置 MySQL 数据源。

## 数据安全

- `.venv` 是本地 Python 环境，不上传到 GitHub。
- 数据库密码和其他敏感信息不应写入 Notebook、SQL 或 README。
- 提交前应检查 `.gitignore` 和 Git 更改列表。

## 项目收获

通过这个项目，练习了以下数据分析能力：

- 使用 Pandas 清洗和转换数据。
- 将清洗后的 CSV 数据导入 MySQL。
- 使用 SQL 回答具体业务问题。
- 使用 Power BI 创建交互式数据仪表板。
- 使用 Git 和 GitHub管理分析项目。

## 参考项目

- [Customer Trends Data Analysis — SQL, Python and Power BI](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI)

## License

许可证信息请参阅 [LICENSE](LICENSE)。