import 'package:flutter/material.dart';

// 状態を持たない（見た目が固定の）StatelessWidgetとして定義
class BalanceSection extends StatelessWidget {
  const BalanceSection({super.key});

  // ★★★ 仮のデータ（後で実際のデータに置き換えます） ★★★
  final double currentBalance = 85500;
  final double spentAmount = 35000; // 今月の総支出
  final double budgetLimit = 50000; // 今月の限度額

  // 進捗率を計算 (0.0 から 1.0 の間)
  double get progressValue => spentAmount / budgetLimit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // 左揃え
      children: [
        const Text(
          '残りの使える金額',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),

        // 1. 残高のハイライト (最も大きく表示)
        Text(
          '¥${currentBalance.toStringAsFixed(0)}',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade700, // 大きく目立つ緑色
          ),
        ),

        const SizedBox(height: 16), // 縦方向のスペース
        // 2. 予算進捗メーターのタイトル
        Text(
          '使用 ¥${spentAmount.toStringAsFixed(0)} / 限度額 ¥${budgetLimit.toStringAsFixed(0)}',
          style: const TextStyle(fontSize: 16),
        ),

        const SizedBox(height: 8),

        // 3. 棒グラフ（LinearProgressIndicator）
        // ClipRRect で角丸を設定
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progressValue, // 進捗率を渡す
            minHeight: 15, // バーの高さ
            // 進捗が限度額を超えたかどうかで色を変更 (警告表示)
            color: progressValue > 1.0 ? Colors.redAccent : Colors.blueAccent,
            backgroundColor: Colors.grey.shade200,
          ),
        ),
      ],
    );
  }
}
