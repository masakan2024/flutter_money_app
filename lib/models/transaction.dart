class Transaction {
  final String id; //識別ID
  final int userId; //ユーザーID
  final double amount; //金額
  final String type; //収入か支出か
  final DateTime date; //記入日
  final String? memo; //任意メモ

  //requiredなものだけコンストラクタで受け取る、これによってインスタンス生成時に必須になる物を識別できる
  Transaction({
    required this.id,
    required this.userId,
    required this.amount,
    required this.type,
    required this.date,
    this.memo,
  });
}
