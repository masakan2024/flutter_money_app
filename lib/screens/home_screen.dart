import 'package:flutter/material.dart';
import 'package:flutter_money/widgets/balance_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 現在どのタブが選択されているかを記憶する変数
  int _selectedIndex = 0;

  // 画面下部のナビゲーションバーに表示される、実際の画面のリスト
  static const List<Widget> _screens = <Widget>[
    // 最初の画面（ホーム）
    Center(child: Text('残高表示エリアをここに作成します')),
    // 2番目の画面（履歴）
    Center(child: Text('履歴カレンダー画面')),
    // 3番目の画面（設定）
    Center(child: Text('設定画面')),
  ];

  // タブがタップされたときに呼ばれる関数
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // 選択されたタブの番号を更新
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('シンプル家計簿'),
        elevation: 0, // AppBarの影を消す
      ),

      // 画面の本体部分: _selectedIndex に応じて画面を切り替える
      body: _screens.elementAt(_selectedIndex),

      // 画面下部のナビゲーションバー
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'ホーム'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: '履歴',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: '設定'),
        ],
        currentIndex: _selectedIndex, // 現在選択中のタブ
        selectedItemColor: Colors.green[800],
        onTap: _onItemTapped, // タップされたときの処理
      ),

      // 高速入力のためのボタン
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: 入力画面への遷移処理
        },
        tooltip: '入力を記録',
        child: const Icon(Icons.add),
      ),
      // FABをナビゲーションバーの上に表示するための配置指定
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
