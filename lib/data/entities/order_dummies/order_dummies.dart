class OrderDummies {
  final String status;
  final String statusName;
  final String total;
  final String productImage;
  final String productName;

  const OrderDummies({
    required this.status,
    required this.statusName,
    required this.total,
    required this.productImage,
    required this.productName,
  });

  static List<OrderDummies> listOrderDummies() {
    return const [
      OrderDummies(
        status: 'CFRM',
        statusName: 'Order Confirmed',
        total: 'Rp500.000',
        productImage: 'assets/shop/racket.png',
        productName:
            'Raket Bulutangkis Badminton Adidas Spieler E05.1 Solar Red',
      ),
      OrderDummies(
        status: 'PAID',
        statusName: 'Paid',
        total: 'Rp2.799.000',
        productImage: 'assets/shop/nb.jpg',
        productName:
            'New Balance 1906r Black Silver Metallic M1906RCH ORIGINAL NB 1906R',
      ),
      OrderDummies(
        status: 'UNPAID',
        statusName: 'Unpaid',
        total: 'Rp2.799.000',
        productImage: 'assets/shop/nb.jpg',
        productName:
            'New Balance 1906r Black Silver Metallic M1906RCH ORIGINAL NB 1906R',
      ),
    ];
  }
}
