import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hackathon_registration/main.dart';

void main() {
  testWidgets('форма показывает введённые данные после «Отправить»',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const RegistrationApp());

    await tester.enterText(find.byType(TextField).first, 'Иванов Иван');
    await tester.tap(find.text('Мне исполнилось 14 лет'));
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byType(Radio<String>).last);
    await tester.tap(find.text('Нужна парковка'));
    await tester.tap(find.text('Онлайн'));
    await tester.pump();

    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dart').last);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'Люблю Flutter');
    await tester.tap(find.text('Отправить'));
    await tester.pumpAndSettle();

    expect(find.text('Ваши данные'), findsOneWidget);
    final text = tester.widget<Text>(
      find.descendant(of: find.byType(AlertDialog), matching: find.byType(Text)).at(1),
    ).data!;
    for (final part in [
      'ФИО: Иванов Иван', 'Есть 14 лет: да', 'Гостей: 2', 'Пол: Ж',
      'Язык: Dart', 'Опыт: 5 из 10', 'Парковка: нужна', 'Формат: Онлайн',
      'О себе: Люблю Flutter',
    ]) {
      expect(text, contains(part));
    }

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Ваши данные'), findsNothing);
  });
}
