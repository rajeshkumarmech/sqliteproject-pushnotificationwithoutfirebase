class Item {
  final int? id;
  final String title;

  Item({this.id, required this.title});

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title};
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(id: map['id'], title: map['title']);
  }
}
