class Transaction {

  String title;
  int amount;
  DateTime date;
  Ttype type;

  Transaction({
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
  });

  static List<Transaction> TransactionList = [
    Transaction(title: "Mamour Mbengue",
        amount: 1000,
        date: DateTime.now(),
        type: Ttype.depot
    ),
    Transaction(title: "Cecile Badji",
        amount: 600,
        date: DateTime.now(),
        type: Ttype.envoi
    ),
    Transaction(title: "Fallou ",
        amount: 1000,
        date: DateTime.now(),
        type: Ttype.reception
    ),
    Transaction(title: "Laye Laye",
        amount: 40000,
        date: DateTime.now(),
        type: Ttype.paiement
    ),
    Transaction(title: "Serigne Fall",
        amount: 25000,
        date: DateTime.now(),
        type: Ttype.retrait
    )

  ];

}

enum Ttype{
  envoi,
  retrait,
  reception,
  paiement,
  depot
}