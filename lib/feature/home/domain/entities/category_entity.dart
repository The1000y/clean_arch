// ignore_for_file: public_member_api_docs, sort_constructors_first
class CategoryEntity {

  String id;
  String name;

  String image;
  DateTime createdAt;   

  CategoryEntity({
    required this.id,
    required this.name,

    required this.image,
    required this.createdAt,
  });

  @override
  String toString() {
    return 'CategoryEntity{id: $id, name: $name, image: $image, createdAt: $createdAt}';
  }



}


