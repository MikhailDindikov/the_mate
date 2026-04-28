class MateCredentailModel {
  final int id;
  String name;
  String note;
  String login;
  String pass;

  MateCredentailModel({
    required this.id,
    required this.name,
    required this.note,
    required this.login,
    required this.pass,
  });

  void credentialChange({
    required String newname,
    required String newnote,
    required String newlogin,
    required String newpass,
  }) {
    name = newname;
    note = newnote;
    login = newlogin;
    pass = newpass;
  }

  factory MateCredentailModel.fromMateMap(Map<String, dynamic> mateMap) =>
      MateCredentailModel(
        id: int.parse(mateMap['id'].toString()),
        name: mateMap['name'],
        note: mateMap['note'],
        login: mateMap['login'],
        pass: mateMap['pass'],
      );

  Map<String, dynamic> toMateMap() => {
        'name': name,
        'note': note,
        'login': login,
        'pass': pass,
      };
}
