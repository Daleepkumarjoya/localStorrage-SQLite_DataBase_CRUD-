class ProductModel {
  final int? id;
  final String title;
  final int age;
  final String desc;
  final String email;
  ProductModel({this.id,required this.title,required this.email,required this.age,required this.desc});

  ProductModel.fromMap(Map<String,dynamic> res):
  id = res['id'],
  title = res['title'],
  age = res['age'],
  desc = res['desc'],
  email = res['email'];

  Map<String, Object?>toMap(){
    return {
      'id':id,
      'title':title,
      'age':age,
      'desc':desc,
      'email':email,
    };
  }
  
}