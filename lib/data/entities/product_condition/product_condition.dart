class ProductCondition {
  final String name;
  final String code;

  const ProductCondition({
    required this.code,
    required this.name,
  });

  static List<ProductCondition> fetchProductCondition() {
    return [
      const ProductCondition(code: '', name: 'Brand-new'),
      const ProductCondition(code: '', name: 'Mint condition'),
      const ProductCondition(code: '', name: 'Like-new'),
      const ProductCondition(code: '', name: 'Excellent'),
      const ProductCondition(code: '', name: 'Good'),
      const ProductCondition(code: '', name: 'Fair'),
    ];
  }
}
