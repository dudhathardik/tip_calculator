class AppModel {
  String? title;
  String? link;
  String? image;

  AppModel({this.title, this.link, this.image});

  AppModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    link = json['link'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['link'] = link;
    data['image'] = image;
    return data;
  }
}
