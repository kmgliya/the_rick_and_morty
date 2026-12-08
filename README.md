# Portal Gun Explorer

Мобильное приложение на Flutter по мотивам мультсериала «Рик и Морти». Данные берутся из открытого API [Rick and Morty API](https://rickandmortyapi.com/documentation) через GET-запросы.

## Возможности

- **Портал:** прыжок в случайное измерение и список его жителей.
- **Досье:** по нажатию на персонажа открывается шторка с данными и сериями, в которых он появлялся.
- **Сканер двойников:** поиск персонажей по имени и статусу, счётчик найденных, подгрузка страниц при прокрутке.
- Обработка ошибок: нет сети, ничего не найдено, сбой сервера.

## Скриншоты

<p align="center">
  <img src="screenshots/portal.png" width="250" alt="Главный экран"/>
  <img src="screenshots/dossier.png" width="250" alt="Досье персонажа"/>
  <img src="screenshots/scanner.png" width="250" alt="Поиск двойников"/>
</p>

## Стек

- Flutter, Dart
- `flutter_bloc`, `equatable`: управление состоянием
- `dio`: HTTP-запросы
- `cached_network_image`: кэширование картинок
- `google_fonts`: шрифты

## Архитектура

Clean Architecture + BLoC:

```
lib/
├── core/            константы, тема, ошибки, утилиты
├── data/            Dio-клиент, модели (fromJson), реализация репозитория
├── domain/          сущности и интерфейс репозитория
└── presentation/    BLoC, экраны, виджеты
```

## Используемые запросы

| Функция           | Запрос                                |
|-------------------|---------------------------------------|
| Локация           | `GET /location/{id}`                  |
| Жители локации    | `GET /character/{id1,id2,...}`        |
| Эпизоды персонажа | `GET /episode/{id1,id2,...}`          |
| Поиск двойников   | `GET /character/?name=&status=&page=` |

## Запуск

```
flutter pub get
flutter run
```