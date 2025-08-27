import 'package:flutter/widgets.dart';

class AppImages {
  static const String _path = 'assets/';

  static const String earthDayPath = '${_path}2k_earth-day.jpg';
  static const String jupiterPath = '${_path}2k_jupiter.jpg';
  static const String marsPath = '${_path}2k_mars.jpg';
  static const String mercuryPath = '${_path}2k_mercury.jpg';
  static const String moonPath = '${_path}2k_moon.jpg';
  static const String neptunePath = '${_path}2k_neptune.jpg';
  static const String saturnPath = '${_path}2k_saturn.jpg';
  static const String starsPath = '${_path}2k_stars.jpg';
  static const String sunPath = '${_path}2k_sun.jpg';
  static const String uranusPath = '${_path}2k_uranus.jpg';
  static const String venusSurfacePath = '${_path}2k_venus_surface.jpg';

  static Image earthDay = Image.asset(earthDayPath);
  static Image jupiter = Image.asset(jupiterPath);
  static Image mars = Image.asset(marsPath);
  static Image mercury = Image.asset(mercuryPath);
  static Image moon = Image.asset(moonPath);
  static Image neptune = Image.asset(neptunePath);
  static Image saturn = Image.asset(saturnPath);
  static Image stars = Image.asset(starsPath);
  static Image sun = Image.asset(sunPath);
  static Image uranus = Image.asset(uranusPath);
  static Image venusSurface = Image.asset(venusSurfacePath);

  static List<String> all = [
    earthDayPath,
    jupiterPath,
    marsPath,
    mercuryPath,
    moonPath,
    neptunePath,
    saturnPath,
    starsPath,
    sunPath,
    uranusPath,
    venusSurfacePath,
  ];
}