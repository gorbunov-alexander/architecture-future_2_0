| Сектор / Кольцо  | Adopt (используем сейчас)                                                                                            | Trial (пилот)                                 | Assess (изучаем)                           | Hold (избегаем / выводим)     |
|------------------|----------------------------------------------------------------------------------------------------------------------|-----------------------------------------------|--------------------------------------------|-------------------------------|
| Платформа данных | Cloud DWH/Lakehouse (Synapse/Snowflake)<br/>Облачное хранилище (S3/Blob)<br/>ETL/ELT оркестратор (Data Factory/Glue) | Data Catalog<br/>Lineage<br/>DQ сервисы       | Fabric / Databricks (lakehouse all-in-one) | SQL Server DWH 2008 (on-prem) |
| Интеграция       | Event streaming (Kafka), API-first, доменные контракты                                                               | Data Mesh (domain data products)              | GraphQL Federation для витрин              | Apache Camel (legacy ESB)     |
| Аналитика / BI   | Портал самообслуживания + Power BI                                                                                   | Semantic Layer (dbt Semantic / Metrics Layer) | Looker / Metabase (альтернативы Power BI)  | PowerBuilder UI               |
| ИИ / ML          | Python ML-платформы                                                                                                  | MLOps (MLflow / Kubeflow)                     | GenAI для self-service BI (Copilot)        | -                             |
| Безопасность     | IAM + RBAC, облачное шифрование (KMS)                                                                                | Data masking / anonymization services         | CASB для SaaS BI                           | -                             |
| Инженерия        | Domain-Driven Design (DDD)<br/>Infrastructure as Code (Terraform)                                                    | GitOps для data pipelines                     | Data Contracts                             | Ручные ETL-скрипты            |

## Сценарии
| Технология              | Поддерживаемые сценарии                                                                |
|-------------------------|----------------------------------------------------------------------------------------|
| Cloud DWH/Lakehouse     | Быстрая финансовая отчётность, масштабируемые витрины для портала, регуляторные отчёты |
| Event streaming (Kafka) | Near real-time аналитика транзакций, интеграция новых финтех-продуктов и партнёров     |
| Портал + Power BI       | Self-service витрины для доменов, дашборды руководства, конструктор отчётов            |
| Data Mesh принципы      | Независимое развитие доменов (финтех, клиники, AI, партнёры) без изменений в DWH       |
| Data Catalog / DQ       | Доверие к KPI, расследование инцидентов качества, аудит для регуляторов                |
| IAM + RBAC              | Ролевой доступ к витринам по доменам, защита PHI/PII, комплаенс при миграции в облако  |
| Python ML-платформы     | Медицинские ИИ-модели (диагностика), скоринг в финтехе, метрики качества в витрине     |