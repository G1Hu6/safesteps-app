class Travel {
  String? name;
  String? image;
  String? location;
  double? ratting;
  double? price;

  Travel({this.name, this.image, this.location, this.price, this.ratting});
}

List<Travel> travelSpots = [
  Travel(
    name: "Niladri Reservoir",
    image: "assets/images/spot1.jpg",
    location: "Tekergat, Sunamgnj",
    ratting: 4.7,
    price: 59,
  ),
  Travel(
    name: "Darma Reservoir",
    image: "assets/images/spot2.jpg",
    location: "Darma, Kuningan",
    ratting: 4.7,
    price: 59,
  ),
  Travel(
    name: "High Rech Park",
    image: "assets/images/spot3.jpg",
    location: "Zeero Point, Sylhet",
    ratting: 4.7,
    price: 59,
  ),
];
