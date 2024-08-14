class ProductCondition {
  final String name;
  final String code;
  final String description;

  const ProductCondition({
    required this.code,
    required this.name,
    required this.description,
  });

  static List<ProductCondition> fetchProductCondition() {
    return [
      const ProductCondition(
          code: '', name: 'Brand-new', description: 'Fresh out the box ✨'),
      const ProductCondition(
          code: '',
          name: 'Mint condition',
          description: 'Practically pristine'),
      const ProductCondition(
          code: '',
          name: 'Like-new',
          description: 'Barely used, almost perfect'),
      const ProductCondition(
          code: '', name: 'Excellent', description: 'Top-notch quality'),
      const ProductCondition(
          code: '', name: 'Good', description: 'Well-loved, shows minor wear'),
      const ProductCondition(
          code: '',
          name: 'Fair',
          description: 'Shows its age, with some blemishes'),
    ];
  }
}
