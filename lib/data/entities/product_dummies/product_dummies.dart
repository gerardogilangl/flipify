class ProductDummies {
  final String title;
  final String price;
  final String condition;
  final String image;
  final String location;

  const ProductDummies({
    required this.title,
    required this.price,
    required this.condition,
    required this.image,
    required this.location,
  });

  static List<ProductDummies> productList() {
    return [
      const ProductDummies(
        title: 'New Balance 1906r Black Silver Metallic',
        price: 'Rp2.799.000',
        condition: 'Brand-new',
        image:
            'https://images.tokopedia.net/img/cache/700/VqbcmM/2023/11/7/8effe035-c2e0-4785-8f60-60079ff785ab.jpg',
        location: 'Jakarta',
      ),
      const ProductDummies(
        title: 'Explore Fusebox—S',
        price: 'Rp89.000',
        condition: 'Mint condition',
        image:
            'https://images.thenorthface.com/is/image/TheNorthFace/NF0A3KYV_KY4_modelback?wid=1300&hei=1510&fmt=jpeg&qlt=90&resMode=sharp2&op_usm=0.9,1.0,8,0',
        location: 'Jakarta',
      ),
      const ProductDummies(
        title: 'Adidas Samba OG Cloud White Black',
        price: 'Rp2.399.000',
        condition: 'Brand-new',
        image:
            'https://images.tokopedia.net/img/cache/900/VqbcmM/2023/11/7/31de2b87-9a75-40f8-965b-60ee1066148c.jpg',
        location: 'Jakarta',
      ),
      const ProductDummies(
        title: 'New Balance 2002 Light Grey 100% Original',
        price: 'Rp2.800.000',
        condition: 'Brand-new',
        image:
            'https://images.tokopedia.net/img/cache/900/VqbcmM/2022/6/18/db76e16b-afeb-4715-a9f9-ffd76f05d871.jpg',
        location: 'Jakarta',
      ),
      const ProductDummies(
        title: 'BREANA GEERING x VANS SKATE OLD SKOOL BLUE BLACK ORIGINAL',
        price: 'Rp2.299.000',
        condition: 'Like-new',
        image:
            'https://images.tokopedia.net/img/cache/900/VqbcmM/2023/3/27/da06af2f-9600-49d7-ad63-d43ec4fc5938.jpg',
        location: 'Jakarta',
      ),
    ];
  }
}
