class PaymentDummies {
  final String name;
  final String image;
  final String code;
  final String type;

  const PaymentDummies({
    required this.name,
    required this.image,
    required this.code,
    required this.type,
  });

  static List<PaymentDummies> paymentList() {
    return [
      const PaymentDummies(
          name: 'Meet up (cash on delivery)',
          image: '',
          code: 'COD',
          type: 'cod'),
      const PaymentDummies(
          name: 'BCA Virtual Account',
          image: 'assets/payment/bca.png',
          code: 'BCA',
          type: 'bank'),
      const PaymentDummies(
          name: 'GoPay',
          image: 'assets/payment/gopay.png',
          code: 'GOPAY',
          type: 'ewallet'),
      const PaymentDummies(
          name: 'BRI Virtual Account',
          image: 'assets/payment/bri.png',
          code: 'BRI',
          type: 'bank'),
      const PaymentDummies(
          name: 'BNI Virtual Account',
          image: 'assets/payment/bni.png',
          code: 'BNI',
          type: 'bank'),
      const PaymentDummies(
          name: 'Mandiri Virtual Account',
          image: 'assets/payment/mandiri.png',
          code: 'MANDIRI',
          type: 'bank'),
      const PaymentDummies(
          name: 'Permata Virtual Account',
          image: 'assets/payment/permata.png',
          code: 'PERMATA',
          type: 'bank'),
      const PaymentDummies(
          name: 'ShopeePay',
          image: 'assets/payment/shopeepay.png',
          code: 'SHOPEEPAY',
          type: 'ewallet'),
      const PaymentDummies(
          name: 'Alfamart',
          image: 'assets/payment/alfamart.png',
          code: 'ALFA',
          type: 'other'),
      const PaymentDummies(
          name: 'Indomaret',
          image: 'assets/payment/indomart.png',
          code: 'INDO',
          type: 'other'),
    ];
  }
}
