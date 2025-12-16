import 'package:flutter/material.dart';
// プロジェクト名 'flutter_money' を使用して screens/home_screen.dart を正しくインポート
import 'package:flutter_money/screens/home_screen.dart';

void main() {
  // Dartプログラムのエントリポイント
  runApp(const KakeiboApp());
}

// アプリのルートウィジェット（アプリの全体設定とテーマを定義）
class KakeiboApp extends StatelessWidget {
  const KakeiboApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ユーザーに見えるアプリのタイトル
      title: 'シンプル家計簿',

      // アプリ全体のデザインテーマ（色、フォントなど）
      theme: ThemeData(
        // メインカラーを緑色に設定
        primarySwatch: Colors.green,
      ),

      // アプリ起動時に最初に表示する画面を指定
      home: const HomeScreen(),
    );
  }
}
