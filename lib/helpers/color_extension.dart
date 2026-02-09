import 'dart:ui';

extension ColorExtension on Color {
  /// Convert the color to a darken color based on the [percent]
  Color darken([int percent = 40]) {
    assert(1 <= percent && percent <= 100);
    final value = 1 - percent / 100;
    return Color.fromARGB(
      (a * 255.0).round() & 0xff,
      ((r * 255.0).round() * value).round(),
      ((g * 255.0).round() * value).round(),
      ((b * 255.0).round() * value).round(),
    );
  }

  Color lighten([int percent = 40]) {
    assert(1 <= percent && percent <= 100);
    final value = percent / 100;
    final redVal = (r * 255.0).round();
    final greenVal = (g * 255.0).round();
    final blueVal = (b * 255.0).round();
    return Color.fromARGB(
      (a * 255.0).round() & 0xff,
      (redVal + ((255 - redVal) * value)).round(),
      (greenVal + ((255 - greenVal) * value)).round(),
      (blueVal + ((255 - blueVal) * value)).round(),
    );
  }

  Color avg(Color other) {
    final thisRed = (r * 255.0).round();
    final thisGreen = (g * 255.0).round();
    final thisBlue = (b * 255.0).round();
    final thisAlpha = (a * 255.0).round();
    final otherRed = (other.r * 255.0).round();
    final otherGreen = (other.g * 255.0).round();
    final otherBlue = (other.b * 255.0).round();
    final otherAlpha = (other.a * 255.0).round();
    return Color.fromARGB(
      (thisAlpha + otherAlpha) ~/ 2,
      (thisRed + otherRed) ~/ 2,
      (thisGreen + otherGreen) ~/ 2,
      (thisBlue + otherBlue) ~/ 2,
    );
  }
}
