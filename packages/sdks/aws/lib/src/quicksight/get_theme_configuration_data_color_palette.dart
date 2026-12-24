// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetThemeConfigurationDataColorPalette({
  /// List of hexadecimal codes for the colors. Minimum of 8 items and maximum of 20 items.
  required final pulumi.Input<List<String>> colors,

  /// Hexadecimal code of a color that applies to charts where a lack of data is highlighted.
  required final pulumi.Input<String> emptyFillColor,

  /// Minimum and maximum hexadecimal codes that describe a color gradient. List of exactly 2 items.
  required final pulumi.Input<List<String>> minMaxGradients,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colors': colors,
      'emptyFillColor': emptyFillColor,
      'minMaxGradients': minMaxGradients,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colors: pulumi.decodeInput(
        map['colors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emptyFillColor: pulumi.decodeInput(
        map['emptyFillColor'],
        pulumi.decodeString,
      ),
      minMaxGradients: pulumi.decodeInput(
        map['minMaxGradients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
