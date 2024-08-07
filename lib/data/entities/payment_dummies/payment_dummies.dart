class PaymentDummies {
  final String name;
  final String image;
  final String code;

  const PaymentDummies({
    required this.name,
    required this.image,
    required this.code,
  });

  static List<PaymentDummies> paymentList() {
    return [
      const PaymentDummies(
          name: 'Meet up (cash on delivery)', image: '', code: 'COD'),
      const PaymentDummies(
          name: 'BCA Virtual Account',
          image: 'assets/payment/bca.png',
          code: 'BCA'),
      const PaymentDummies(
          name: 'GoPay', image: 'assets/payment/gopay.png', code: 'GOPAY'),
    ];
  }
}
