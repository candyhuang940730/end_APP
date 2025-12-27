import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// 注意：請確認您的專案名稱是否為 end_project
// 如果您的 pubspec.yaml 中的 name 是別的 (例如 dino_app)，請將下面的 end_project 改成您的專案名稱
import 'package:end_project/main.dart';

void main() {
  testWidgets('Dinosaur App smoke test', (WidgetTester tester) async {
    // 1. 建置 App (將 MyApp 改為您的 DinosaurApp)
    await tester.pumpWidget(const DinosaurApp());

    // 2. 驗證 App 是否成功啟動並顯示標題 '恐龍百科'
    expect(find.text('恐龍百科'), findsOneWidget);

    // 3. 驗證底部導航列的三個分頁標籤是否存在
    expect(find.text('侏羅紀'), findsOneWidget);
    expect(find.text('白堊紀'), findsOneWidget);
    expect(find.text('非恐龍'), findsOneWidget);

    // 4. 點擊 '白堊紀' 分頁 (測試導航功能)
    await tester.tap(find.text('白堊紀'));
    await tester.pump(); // 等待動畫完成

    // 這裡可以加入更多驗證，例如確認切換後某些元素是否存在
    // 目前這樣已足夠作為一個基本的啟動測試 (Smoke Test)
  });
}