/// Shehar ka ek area/mohalla.
class Area {
  const Area({required this.name, this.note});

  final String name;
  final String? note;
}

/// Ek shehar aur uske areas.
class City {
  const City({required this.name, required this.areas});

  final String name;
  final List<Area> areas;
}