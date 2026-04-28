class MateEventModel {
  final int id;
  String name;
  String type;
  String info;
  String day;
  String month;
  String year;
  String time;
  String remind;

  MateEventModel({
    required this.id,
    required this.name,
    required this.type,
    required this.info,
    required this.day,
    required this.month,
    required this.year,
    required this.time,
    required this.remind,
  });

  void eventChange({
    required String newname,
    required String newtype,
    required String newinfo,
    required String newday,
    required String newmonth,
    required String newyear,
    required String newtime,
  }) {
    name = newname;
    type = newtype;
    info = newinfo;
    day = newday;
    month = newmonth;
    year = newyear;
    time = newtime;
  }

  factory MateEventModel.fromMateMap(Map<String, dynamic> mateMap) =>
      MateEventModel(
        id: int.parse(mateMap['id'].toString()),
        name: mateMap['name'],
        type: mateMap['type'],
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
        'info': info,
        'day': day,
        'month': month,
        'year': year,
        'time': time,
        'remind': remind,
      };
}
