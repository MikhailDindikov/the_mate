class MatePaymentModel {
  final int id;
  String name;
  String type;
  String amount;
  String info;
  String day;
  String month;
  String year;
  String time;
  String remind;

  MatePaymentModel({
    required this.id,
    required this.name,
    required this.type,
    required this.amount,
    required this.info,
    required this.day,
    required this.month,
    required this.year,
    required this.time,
    required this.remind,
  });

  void paymentChange({
    required String newname,
    required String newtype,
    required String newamount,
    required String newinfo,
    required String newday,
    required String newmonth,
    required String newyear,
    required String newtime,
  }) {
    name = newname;
    type = newtype;
    amount = newamount;
    info = newinfo;
    day = newday;
    month = newmonth;
    year = newyear;
    time = newtime;
  }

  factory MatePaymentModel.fromMateMap(Map<String, dynamic> mateMap) =>
      MatePaymentModel(
        id: int.parse(mateMap['id'].toString()),
        name: mateMap['name'],
        type: mateMap['type'],
        amount: mateMap['amount'],
        info: mateMap['info'],
        day: mateMap['day'],
        month: mateMap['month'],
        year: mateMap['year'],
        time: mateMap['time'],
        remind: mateMap['remind'],
      );

  Map<String, dynamic> toMateMap() => {
        'name': name,
        'type': type,
        'amount': amount,
        'info': info,
        'day': day,
        'month': month,
        'year': year,
        'time': time,
        'remind': remind,
      };
}
