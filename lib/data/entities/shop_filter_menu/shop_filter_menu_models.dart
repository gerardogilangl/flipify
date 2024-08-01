class ShopFilterMenuModels {
  final String title;
  final String? image;

  const ShopFilterMenuModels({required this.title, this.image});

  static List<ShopFilterMenuModels> fetchShopFilter() {
    return [
      const ShopFilterMenuModels(
          title: 'Filter', image: 'assets/icons/filter-lines.png'),
      const ShopFilterMenuModels(
        title: 'Location',
      ),
      const ShopFilterMenuModels(
        title: 'Brand',
      ),
      const ShopFilterMenuModels(
        title: 'Category',
      ),
    ];
  }
}
