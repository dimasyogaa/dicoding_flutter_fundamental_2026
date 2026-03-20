enum NavigationRoute {
  mainRoute('/'),
  detailRoute('/detail'),
  themeRoute('/theme');

  const NavigationRoute(this.name);

  final String name;
}
