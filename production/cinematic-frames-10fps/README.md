# Cinematic painterly frames — 10 fps

Папка для покадровой перерисовки `production/draft-frames-10fps` в кинематографичной painterly-анимации.

- Источник: `frame_0001.jpg` … `frame_0194.jpg`, 720×1280, 10 fps.
- Оригиналы не перезаписываются.
- Готовые кадры сохраняются с теми же именами.
- Промпт: [`PROMPT.md`](PROMPT.md).
- Контактный лист готовых кадров: [`contact-sheet.jpg`](contact-sheet.jpg).
- Статус по всем кадрам: [`manifest.csv`](manifest.csv).

## Прогресс

На текущий момент AI-перерисовано **99 из 194** кадров:

`0001–0096`, `0100`, `0150`, `0194`.

## Логотип LITENERGY

Логотип не рисуется генератором. Для кадров с куполом и финальным брендовым экраном используются только репозиторные PNG:

- `reference-frames/litenergy-logo-flame.png`
- `reference-frames/litenergy-wordmark.png`
- `reference-frames/litenergy-logo-repo-white.png`

Плановые зоны композитинга:

- `0160–0169` — логотип на куполе парашюта;
- `0170–0194` — финальный LITENERGY-экран; CapCut-outro из исходника заменяется.

Остальные кадры ожидают следующего прохода. Лимит среды — 10 AI-генераций изображений за один ход.

## Проверка комплектности

```bash
python3 production/check-cinematic-frames.py
```

Скрипт проверяет наличие всех 194 выходных файлов и размер 720×1280.
