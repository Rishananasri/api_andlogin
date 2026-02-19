class modelclass {
  final int? id;
  final String? name;
  final String? role;
  final String? avatar;

  modelclass({this.avatar, this.id, this.name, this.role});

  factory modelclass.fromJson(Map<String, dynamic> json) {
    return modelclass(
      id: json['id'],
      name: json['name'],
      role: json['role'],
      avatar: json['avatar'],
    );
  }
}
