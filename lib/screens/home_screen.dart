import 'package:flutter/material.dart';
// ★★★ 修正: 正しいプロジェクト名で BalanceSection のみをインポート ★★★
import 'package:flutter_money/widgets/balance_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // タブがタップされたときに呼ばれる関数
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('シンプル家計簿'), elevation: 0),

      // ★★★ body の修正: BalanceSection のみを配置 ★★★
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            // 1. 残高/予算エリア（一番重要な要素）
            Padding(
              padding: EdgeInsets.all(20.0),
              child: BalanceSection(), // 作成済みのウィジェットを呼び出し
            ),

            // ★★★ SummarySectionとDividerは一旦削除またはコメントアウト ★★★
            // Divider(),
            // Padding(
            //   padding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 20.0),
            //   child: Text('サマリーエリアは後で実装します'),
            // ),
          ],
        ),
      ),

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
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green[800],
        onTap: _onItemTapped,
      ),

      // 高速入力のためのボタン
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: 入力画面への遷移処理
        },
        tooltip: '入力を記録',
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
