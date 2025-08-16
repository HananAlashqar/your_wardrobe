class Item {
  final String imgPath;
  final double price;
  final String name;
  final String location;

  Item({
    required this.imgPath,
    required this.price,
    required this.name,
    this.location = 'U R Wardrobe',
  });
}

final List<Item> items = [
  Item(name: 'Jeins Dress', price: 158.9, imgPath: "assets/img/p1.jpg"),
  Item(name: 'Casual', price: 177.5, imgPath: "assets/img/p2.jpg"),
  Item(name: 'Evening Clothes', price: 100, imgPath: "assets/img/p3.jpg"),
  Item(name: 'Winter Coat', price: 750, imgPath: "assets/img/p4.jpg"),
  Item(name: 'Designer & Black dree', price: 368, imgPath: "assets/img/p5.jpg"),
  Item(name: 'Silver Dress', price: 168, imgPath: "assets/img/p6.jpg"),
  Item(name: 'Silk Scarf', price: 249, imgPath: "assets/img/p7.jpg"),
  Item(name: 'Wedding Dress', price: 873, imgPath: "assets/img/p8.jpg"),
  Item(name: 'Evening Gown', price: 364, imgPath: "assets/img/p9.jpg"),
  Item(name: 'product 10', price: 199, imgPath: "assets/img/p10.jpg"),
  Item(name: 'Formal Shirt', price: 300, imgPath: "assets/img/p11.jpg"),
  Item(name: 'Nice T-shirt', price: 489, imgPath: "assets/img/p12.jpg"),
];