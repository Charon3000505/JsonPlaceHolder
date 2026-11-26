// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jsonplaceholder/main.dart';
import 'package:jsonplaceholder/model/todos.dart';
import 'package:jsonplaceholder/widget/async_data_view.dart';
import 'package:jsonplaceholder/widget/todo_widget.dart';

void main() {
  testWidgets('shows the retro archive theme', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.textTheme.bodyMedium?.fontFamily, 'monospace');
    expect(find.text('JSON PLACEHOLDER'), findsOneWidget);
    expect(find.text('PUBLIC DATA ARCHIVE  /  VOL. 01'), findsOneWidget);
  });

  testWidgets('search narrows the archive results', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AsyncDataView<String>(
            onFetch: () async => ['Alpha record', 'Beta note'],
            searchText: (item) => item,
            filterOptions: const ['All', 'Beta only'],
            filterPredicate: (item, filter) =>
                filter == 'All' || item.startsWith('Beta'),
            itemBuilder: (context, item, index) => ListTile(title: Text(item)),
            title: 'Records',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('BETA ONLY'));
    await tester.pumpAndSettle();

    expect(find.text('Beta note'), findsOneWidget);
    expect(find.text('Alpha record'), findsNothing);

    await tester.tap(find.text('ALL'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'beta');
    await tester.pumpAndSettle();

    expect(find.text('Beta note'), findsOneWidget);
    expect(find.text('Alpha record'), findsNothing);
    expect(find.text('1 DARI 2 ENTRI'), findsOneWidget);
  });

  testWidgets('todo checkbox updates its completion state', (
    WidgetTester tester,
  ) async {
    var completed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) => Scaffold(
            body: TodoWidget(
              todos: Todos(
                userId: 1,
                id: 1,
                title: 'Test task',
                completed: completed,
              ),
              onChanged: (value) => setState(() {
                completed = value ?? false;
              }),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(completed, isTrue);
    expect(find.text('SELESAI'), findsOneWidget);
  });
}
