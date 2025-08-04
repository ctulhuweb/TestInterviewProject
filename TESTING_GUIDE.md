# Руководство по тестированию

## Обзор

Проект уже содержит полный набор RSpec тестов для проверки функциональности. Тесты покрывают:

- ✅ Модели (валидации, scope'ы, методы)
- ✅ Контроллеры (все CRUD операции)
- ✅ Системные тесты (пользовательский интерфейс)
- ✅ Маршруты
- ✅ Фабрики для тестовых данных

## Структура тестов

```
spec/
├── factories/
│   └── tasks.rb              # Фабрики для создания тестовых данных
├── models/
│   └── task_spec.rb          # Тесты модели Task
├── controllers/
│   └── tasks_controller_spec.rb  # Тесты контроллера
├── system/
│   └── tasks_spec.rb         # Системные тесты (UI)
├── routing/
│   └── tasks_routing_spec.rb # Тесты маршрутов
├── spec_helper.rb            # Базовая конфигурация RSpec
└── rails_helper.rb           # Rails конфигурация
```

## Запуск тестов

### Установка зависимостей
```bash
bundle install
```

### Создание тестовой базы данных
```bash
rails db:create RAILS_ENV=test
rails db:migrate RAILS_ENV=test
```

### Запуск всех тестов
```bash
bundle exec rspec
```

### Запуск конкретных тестов
```bash
# Только тесты модели
bundle exec rspec spec/models/

# Только тесты контроллера
bundle exec rspec spec/controllers/

# Только системные тесты
bundle exec rspec spec/system/

# Конкретный файл
bundle exec rspec spec/models/task_spec.rb

# Конкретный тест
bundle exec rspec spec/models/task_spec.rb:15
```

### Полезные опции
```bash
# Подробный вывод
bundle exec rspec --format documentation

# Быстрый вывод
bundle exec rspec --format progress

# Случайный порядок тестов
bundle exec rspec --order random

# Запуск только упавших тестов
bundle exec rspec --only-failures
```

## Что тестируется

### Модель Task (`spec/models/task_spec.rb`)
- ✅ Валидации (title и description обязательны)
- ✅ Scope'ы (completed, pending, ordered_by_created)
- ✅ Метод toggle_completion!
- ✅ Фабрики для различных состояний

### Контроллер TasksController (`spec/controllers/tasks_controller_spec.rb`)
- ✅ GET #index - список задач
- ✅ GET #show - просмотр задачи
- ✅ GET #new - форма создания
- ✅ GET #edit - форма редактирования
- ✅ POST #create - создание задачи
- ✅ PUT #update - обновление задачи
- ✅ DELETE #destroy - удаление задачи
- ✅ PATCH #toggle - переключение статуса

### Системные тесты (`spec/system/tasks_spec.rb`)
- ✅ Создание задач через UI
- ✅ Редактирование задач
- ✅ Удаление задач
- ✅ Переключение статуса
- ✅ Валидация форм
- ✅ Навигация между страницами
- ✅ Отображение ошибок

### Маршруты (`spec/routing/tasks_routing_spec.rb`)
- ✅ Все REST маршруты
- ✅ Именованные маршруты
- ✅ Корневой маршрут

## Фабрики

### Базовая фабрика
```ruby
create(:task)  # Создает задачу с случайными данными
```

### Специализированные фабрики
```ruby
create(:task, :completed)           # Выполненная задача
create(:task, :with_long_title)     # Задача с длинным заголовком
create(:task, :with_short_description)  # Задача с коротким описанием
```

## Добавление новых тестов

### Для модели
```ruby
# spec/models/task_spec.rb
describe "new feature" do
  it "does something" do
    task = create(:task)
    # ваш тест
  end
end
```

### Для контроллера
```ruby
# spec/controllers/tasks_controller_spec.rb
describe "POST #new_action" do
  it "performs the action" do
    post :new_action, params: { id: task.id }
    expect(response).to be_successful
  end
end
```

### Для системных тестов
```ruby
# spec/system/tasks_spec.rb
describe "New feature" do
  it "works in the browser" do
    visit tasks_path
    # взаимодействие с UI
    expect(page).to have_content("Expected result")
  end
end
```

## Советы по тестированию

### 1. Используйте фабрики
```ruby
# Хорошо
task = create(:task)

# Плохо
task = Task.create(title: "Test", description: "Test")
```

### 2. Тестируйте граничные случаи
```ruby
context "with invalid data" do
  it "shows validation errors" do
    # тест с невалидными данными
  end
end
```

### 3. Используйте контексты
```ruby
context "when user is logged in" do
  # тесты для авторизованного пользователя
end

context "when user is not logged in" do
  # тесты для неавторизованного пользователя
end
```

### 4. Проверяйте изменения
```ruby
it "creates a new task" do
  expect {
    post :create, params: { task: valid_attributes }
  }.to change(Task, :count).by(1)
end
```

## Отладка тестов

### Просмотр логов
```bash
bundle exec rspec --format documentation --backtrace
```

### Запуск одного теста
```bash
bundle exec rspec spec/models/task_spec.rb:25
```

### Отладка в тестах
```ruby
it "debugs the test" do
  task = create(:task)
  puts "Task: #{task.inspect}"  # Временный вывод
  # ваш тест
end
```

## Покрытие тестами

Текущие тесты покрывают:
- ✅ 100% модели Task
- ✅ 100% контроллера TasksController
- ✅ Основные сценарии UI
- ✅ Все маршруты

## Расширение тестов

При добавлении новых функций рекомендуется:

1. **Сначала написать тест** (TDD подход)
2. **Добавить фабрики** для новых моделей
3. **Тестировать контроллеры** для новых действий
4. **Добавить системные тесты** для UI
5. **Обновить существующие тесты** при изменении логики

## Полезные команды

```bash
# Проверка синтаксиса
bundle exec rspec --dry-run

# Быстрый запуск
bundle exec rspec --fail-fast

# Параллельный запуск (если установлен parallel_tests)
bundle exec parallel_rspec spec/
```

## Заключение

Тесты обеспечивают надежность кода и помогают при рефакторинге. Используйте их как документацию к функциональности и как защиту от регрессий.