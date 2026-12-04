# omp-hybrid-starter

Стартовый шаблон OMP с двумя режимами-оркестраторами и одним локальным Qwen worker:

- `engineer`: GPT-6.1 Terra, medium;
- `scientist`: GPT-6.2 Sol, medium;
- `qwen-worker`: Qwen4-35B-A3B на Strata GPU, max.

В обоих режимах оркестратор планирует задачу и проверяет результат. Исследование репозитория, правки и команды выполняет единственный worker `qwen-worker`.

## Подготовка

1. Войдите в OMP через ChatGPT/Codex subscription, если еще не входили:

   ```powershell
   omp login openai-codex
   ```

2. Установите пользовательский provider из `models.yml`:

   ```powershell
   .\setup.ps1
   ```

   OMP хранит определения custom endpoints в `%USERPROFILE%\.omp\agent\models.yml`; проектного `models.yml` у OMP нет. Скрипт откажется перезаписывать существующий файл, чтобы сохранить другие custom providers. В таком случае вручную объедините запись `providers.strata130k` из репозитория с глобальным файлом. Используйте `& .\setup.ps1 -ReplaceModelsFile` только если хотите заменить его целиком; существующий файл будет сохранен как резервная копия.

3. Убедитесь, что локальный сервер Qwen доступен по `http://10.8.0.10:80/v1`, затем проверьте обнаружение моделей:

   ```powershell
   omp models strata130k
   omp models openai-codex
   ```

В репозитории endpoint указан как `10.8.0.10`; замените адрес в `models.yml`, если адрес вашего GPU сервера другой.

## Запуск режима

Запускайте OMP из корня этого репозитория. Проектные пресеты сразу выбирают нужного оркестратора и thinking effort:

```powershell
omp --preset engineer
```

```powershell
omp --preset scientist
```

Затем выберите соответствующий skill через `/skill:engineer` или `/skill:scientist`, либо сформулируйте запрос, подходящий его описанию. Skills не могут переключить уже работающую модель, поэтому начальный `--preset` важен. Идентификаторы проверены в OMP 19.4.3: `openai-codex/gpt-6.1-terra` и `openai-codex/gpt-6.2-sol`.

Настройки в `.omp/config.yml` применяются только в этом проекте и перекрывают одноименные глобальные настройки OMP. Основная модель при запуске без пресета остается локальной Qwen, как в исходном конфиге.

## Настройки

- `.omp/config.yml` — проектный overlay; значения из него имеют приоритет над глобальным `~/.omp/agent/config.yml`.
- `.omp/skills/engineer/SKILL.md` и `.omp/skills/scientist/SKILL.md` — два режима оркестратора.
- `.omp/agents/qwen-worker.md` — единственный проектный агент, закрепленный за локальным Qwen и `max`.
- `models.yml` — шаблон custom provider; OMP требует скопировать его в пользовательский каталог через `setup.ps1`.

Список disabled agents в `.omp/config.yml` выключает встроенных агентов, включая общий `task` agent, но сохраняет project agent `qwen-worker`. Лимит concurrency равен одному, глубина делегирования — одному уровню.
