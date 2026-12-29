# StudyDays — лабораторна робота Jenkins CI/CD

Виконавиця: Батуріна Вероніка Андріївна.

## Мета
Налаштувати Jenkins Controller, окремий агент та сервер розгортання. Вихідний застосунок LifeDays надано викладачем; адаптація використовує Docker Compose замість окремих ВМ. Передавання артефакту здійснюється через спільний Docker volume, а не SSH.

## Архітектура
```mermaid
flowchart LR
 G[GitHub] --> C[Jenkins Controller]
 C --> A[Linux Agent]
 A --> V[Release volume]
 V --> D[Deployment server: Nginx + Gunicorn]
 A -->|HTTP smoke test| D
```

## Налаштування
1. `docker compose up -d --build controller deployment`
2. `docker compose exec controller cat /var/jenkins_home/secrets/initialAdminPassword`
3. Відкрити приватний forwarded port 8080, завершити налаштування Jenkins.
4. Manage Jenkins → Nodes → New Node: permanent agent, name і label `linux-python`, remote root `/home/jenkins/agent`, launch by connecting to controller. Створити агент, скопіювати його secret у локальний `.env` як `JENKINS_SECRET=...` (не публікувати).
5. `docker compose --profile agent up -d --build agent`
6. Створити Pipeline → Pipeline script from SCM → Git → URL власного репозиторію, branch `*/main`, script path `Jenkinsfile`. Натиснути Build Now.
7. Перевірити приватний forwarded port 8000 та `/health`.

## Етапи пайплайну
Checkout, Dependencies, Tests (JUnit), Package (tar.gz), Deploy (shared volume), Smoke test (HTTP).

## Звіт про перевірку
Фактичні результати та скриншоти потрібно додати після запуску: Docker versions, три контейнери, online agent, pipeline stages, console output, JUnit, сторінка застосунку, health endpoint. Не підтверджено виконання Jenkins у Codespaces на момент підготовки файлів.

## Обмеження
Навчальне розгортання через спільний том; не production-конфігурація. Для повторного розгортання зі зміненими залежностями потрібно перебудувати deployment image. Порти залишати приватними. Секрети не комітити.
