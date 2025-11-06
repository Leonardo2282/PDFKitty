# PDFKitty

iOS 15+, SwiftUI, MVVM, Core Data, PDFKit.

## Возможности
- Добавление фото (PHPicker) → конвертация в PDF.
- Список сохранённых PDF (имя, расширение, дата, превью).
- Открытие в читалке, шаринг, удаление.
- Объединение 2 PDF в новый.

## Архитектура
- MVVM + Services + Repository.
- Хранение: Core Data (метаданные), файлы в Documents/.

## Запуск
- Xcode 14+, iOS 15+.
- Открой проект, собери на симулятор/девайс.

## Заметки
- Thumbnail из первой страницы (PDFKit).
- Большие файлы не кладём в Core Data.
- Unit-тест на PDFMerger/PDFGenerator — по желанию.
