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
          code: 'BrandNew',
          name: 'Brand-new',
          description: 'Fresh out the box ✨'),
      const ProductCondition(
          code: 'MintCondition',
          name: 'Mint condition',
          description: 'Practically pristine'),
      const ProductCondition(
          code: 'LikeNew',
          name: 'Like-new',
          description: 'Barely used, almost perfect'),
      const ProductCondition(
          code: 'Excellent',
          name: 'Excellent',
          description: 'Top-notch quality'),
      const ProductCondition(
          code: 'Good',
          name: 'Good',
          description: 'Well-loved, shows minor wear'),
      const ProductCondition(
          code: 'Fair',
          name: 'Fair',
          description: 'Shows its age, with some blemishes'),
    ];
  }

  static List<ProductCondition> fetchProductConditionFilter() {
    return [
      const ProductCondition(code: '', name: 'Semua', description: ''),
      const ProductCondition(
          code: 'BrandNew',
          name: 'Brand-new',
          description: 'Fresh out the box ✨'),
      const ProductCondition(
          code: 'MintCondition',
          name: 'Mint condition',
          description: 'Practically pristine'),
      const ProductCondition(
          code: 'LikeNew',
          name: 'Like-new',
          description: 'Barely used, almost perfect'),
      const ProductCondition(
          code: 'Excellent',
          name: 'Excellent',
          description: 'Top-notch quality'),
      const ProductCondition(
          code: 'Good',
          name: 'Good',
          description: 'Well-loved, shows minor wear'),
      const ProductCondition(
          code: 'Fair',
          name: 'Fair',
          description: 'Shows its age, with some blemishes'),
    ];
  }
}
