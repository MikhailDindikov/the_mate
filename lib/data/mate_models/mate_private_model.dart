class MatePrivateModel {
  final int id;
  String name;
  String note;

  MatePrivateModel({
    required this.id,
    required this.name,
    required this.note,
  });

  void privateChange({
    required String newname,
    required String newnote,
  }) {
    name = newname;
    note = newnote;
  }

  factory MatePrivateModel.fromMateMap(Map<String, dynamic> mateMap) =>
      MatePrivateModel(
        id: int.parse(mateMap['id'].toString()),
        name: mateMap['name'],
        note: mateMap['note'],
      );

  Map<String, dynamic> toMateMap() => {
        'name': name,
        'note': note,
      };
}
