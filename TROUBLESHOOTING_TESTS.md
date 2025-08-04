# Устранение проблем с тестами

## Проблемы с системными тестами

### 1. Ошибка Selenium в Codespaces
```
Selenium::WebDriver::Error::SessionNotCreatedError:
  session not created: probably user data directory is already in use
```

**Решение:** Используйте специальные тесты для Codespaces:
```bash
bundle exec rspec spec/system/tasks_spec_codespaces.rb
```

### 2. Ошибка с assigns
```
NoMethodError: assigns has been extracted to a gem
```

**Решение:** Гем `rails-controller-testing` уже добавлен в Gemfile.

### 3. Ошибка с базой данных
```
ActiveRecord::NoDatabaseError: Unknown database 'testinterviewproject_test'
```

**Решение:**
```bash
rails db:create RAILS_ENV=test
rails db:migrate RAILS_ENV=test
```

### 4. Ошибка с JavaScript в системных тестах
```
Capybara::ElementNotFound: Unable to find css "input[type='submit']"
```

**Решение:** Используйте простые тесты без JavaScript:
```bash
bundle exec rspec spec/system/tasks_spec_simple.rb
```

## Альтернативные команды для запуска тестов

### Для Codespaces (рекомендуется):
```bash
# Все тесты кроме системных с JavaScript
bundle exec rspec spec/models/ spec/controllers/ spec/routing/ spec/system/tasks_spec_codespaces.rb

# Только системные тесты для Codespaces
bundle exec rspec spec/system/tasks_spec_codespaces.rb
```

### Для локальной разработки:
```bash
# Все тесты
bundle exec rspec

# Только системные тесты с JavaScript
bundle exec rspec spec/system/tasks_spec.rb
```

## Проверка работоспособности

### 1. Проверьте, что база данных создана:
```bash
rails db:environment:set RAILS_ENV=test
rails db:create RAILS_ENV=test
rails db:migrate RAILS_ENV=test
```

### 2. Проверьте, что гемы установлены:
```bash
bundle install
```

### 3. Запустите простые тесты:
```bash
bundle exec rspec spec/models/
bundle exec rspec spec/controllers/
bundle exec rspec spec/routing/
```

### 4. Запустите системные тесты без JavaScript:
```bash
bundle exec rspec spec/system/tasks_spec_codespaces.rb
```

## Ожидаемый результат

При успешном запуске вы должны увидеть:
```
XX examples, 0 failures
```

Если есть ошибки, они будут показаны с подробным описанием проблемы.