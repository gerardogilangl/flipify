class BottomNavMenu {
  final String title;
  final String icon;
  final int index;

  const BottomNavMenu({
    required this.icon,
    required this.title,
    required this.index,
  });

  static List<BottomNavMenu> bottomNavList() {
    return [
      const BottomNavMenu(
          icon: 'assets/bottomnav/home.svg', title: 'Home', index: 0),
      const BottomNavMenu(
          icon: 'assets/bottomnav/chat.svg', title: 'Chat', index: 1),
      const BottomNavMenu(
          icon: 'assets/bottomnav/upload.svg', title: 'Upload', index: 0),
      const BottomNavMenu(
          icon: 'assets/bottomnav/bell.svg', title: 'Updates', index: 2),
      const BottomNavMenu(
          icon: 'assets/bottomnav/userbox.svg', title: 'Profile', index: 3),
    ];
  }
}
