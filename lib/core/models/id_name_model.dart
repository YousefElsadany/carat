class IdNameModel {
  int? id;
  String? name;
  String? value;

  IdNameModel({this.id, this.name, this.value});

  IdNameModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
