import 'package:shared_preferences/shared_preferences.dart';

import 'package:mehngai_tracker/data/models/area.dart';

/// Shehar/area ki list aur user ka chuna hua area (phone mein save).
/// Baad mein yeh list Firebase se bhi aa sakti hai, baaki app ko farq nahi padega.
class AreaRepository {
  static const String _cityKey = 'selected_city_v1';
  static const String _areaKey = 'selected_area_v1';

  static const List<City> cities = [
    City(name: 'Karachi', areas: [
      Area(name: 'Gulshan-e-Iqbal', note: 'Block 1 se 17'),
      Area(name: 'North Nazimabad', note: 'Block A se N'),
      Area(name: 'Saddar', note: 'Empress Market ke aas paas'),
      Area(name: 'Korangi', note: 'Industrial aur residential'),
      Area(name: 'Malir', note: 'Malir Cantt aur Malir City'),
    ]),
    City(name: 'Lahore', areas: [
      Area(name: 'Gulberg'),
      Area(name: 'Model Town'),
      Area(name: 'Johar Town'),
      Area(name: 'Anarkali'),
    ]),
    City(name: 'Islamabad', areas: [
      Area(name: 'F-10'),
      Area(name: 'G-11'),
      Area(name: 'I-8'),
      Area(name: 'Blue Area'),
    ]),
    City(name: 'Peshawar', areas: [
      Area(name: 'Hayatabad'),
      Area(name: 'University Town'),
      Area(name: 'Saddar'),
      Area(name: 'Peshawar Cantt'),
    ]),
  ];

  /// Home screen yahan se current area parh sakti hai.
  String selectedCity = 'Karachi';
  String selectedArea = 'Gulshan-e-Iqbal';

  /// Pehle se save kiya hua area wapas lata hai (nahi hai to null).
  Future<(String, String)?> loadSelected() async {
    final prefs = await SharedPreferences.getInstance();
    final city = prefs.getString(_cityKey);
    final area = prefs.getString(_areaKey);
    if (city == null || area == null) return null;
    selectedCity = city;
    selectedArea = area;
    return (city, area);
  }

  Future<void> saveSelected(String city, String area) async {
    selectedCity = city;
    selectedArea = area;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cityKey, city);
    await prefs.setString(_areaKey, area);
  }
}