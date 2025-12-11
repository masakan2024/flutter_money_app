// lib/screens/input_screen.dart

import 'package:flutter/material.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  // フォームで入力された値を保持するための変数
  String _transactionType = 'Expense'; // 初期値は「支出」
  TextEditingController _amountController = TextEditingController();
  TextEditingController _memoController = TextEditingController();
  DateTime _selectedDate = DateTime.now(); // 初期値は今日の日付

  // 日付選択ダイアログを表示する関数
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // 記録を保存する（仮の）関数
  void _saveTransaction() {
    // TODO: ここにTransactionモデルを使ってデータを保存する処理を書きます。

    // 必須入力項目のチェック
    if (_amountController.text.isEmpty) {
      // エラー表示（スナックバーなど）
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('金額を入力してください。')));
      return;
    }

    // 記録完了後、前の画面（ホーム）に戻る
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('取引の記録'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. 収入/支出のトグルスイッチ
            _buildTypeToggle(),
            const SizedBox(height: 24),

            // 2. 金額入力フィールド (キーボードは数字のみ)
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                labelText: '金額',
                hintText: '0',
                prefixText: '¥ ',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // 3. 日付ピッカー
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('日付'),
              subtitle: Text(
                '${_selectedDate.year}/${_selectedDate.month}/${_selectedDate.day}',
                style: const TextStyle(fontSize: 16),
              ),
              trailing: const Icon(Icons.edit),
              onTap: () => _selectDate(context),
            ),
            const SizedBox(height: 16),

            // 4. メモ入力フィールド
            TextField(
              controller: _memoController,
              decoration: const InputDecoration(
                labelText: 'メモ (任意)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),

            // 5. 記録ボタン
            ElevatedButton(
              onPressed: _saveTransaction,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                '記録を完了する',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 収入/支出を切り替えるトグルウィジェット
  Widget _buildTypeToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _transactionType = 'Expense';
            });
          },
          icon: const Icon(Icons.remove),
          label: const Text('支出'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _transactionType == 'Expense'
                ? Colors.red.shade700
                : Colors.grey.shade300,
            foregroundColor: _transactionType == 'Expense'
                ? Colors.white
                : Colors.black,
            minimumSize: const Size(150, 50),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _transactionType = 'Income';
            });
          },
          icon: const Icon(Icons.add),
          label: const Text('収入'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _transactionType == 'Income'
                ? Colors.green.shade700
                : Colors.grey.shade300,
            foregroundColor: _transactionType == 'Income'
                ? Colors.white
                : Colors.black,
            minimumSize: const Size(150, 50),
          ),
        ),
      ],
    );
  }
}
