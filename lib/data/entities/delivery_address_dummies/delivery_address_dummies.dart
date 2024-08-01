class DeliveryAddressDummies {
  final String name;
  final String phone;
  final String email;
  final String address;
  final String note;

  const DeliveryAddressDummies({
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.note,
  });

  static List<DeliveryAddressDummies> deliveryAddressList() {
    return [
      const DeliveryAddressDummies(
        name: 'Kevin Durrant',
        phone: '+62899123551',
        email: 'kevind@yahoo.com',
        address: 'Jalan cilamaya 07\nJakarta Pusat, DKI Jakarta 11110',
        note: 'Note : Pagar Abu-Abu',
      ),
      const DeliveryAddressDummies(
        name: 'Steven Curry',
        phone: '+628128890123',
        email: 'stevenCurry@yahoo.com',
        address: 'Jalan Utan Kayu Utara\nJakarta Timur, DKI Jakarta 11110',
        note: 'Note : Gang Betawi',
      ),
    ];
  }
}
