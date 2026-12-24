class ModelCategory {
  List<Categorys>? category;

  ModelCategory({this.category});

  ModelCategory.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      category = <Categorys>[];
      json['list'].forEach((v) {
        category!.add(Categorys.fromJson(v));
      });
    }
  }
}

class Categorys {
  String? slug;
  String? name;
  String? url;
  String? image;

  Categorys({this.slug, this.name, this.url, this.image});

  Categorys.fromJson(Map<String, dynamic> json) {
    slug = json['slug'];
    name = json['name'];
    url = json['url'];
    image = json['image'];
  }
}
