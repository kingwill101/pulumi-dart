// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThemeConfigurationDataColorPalette({
  /// List of hexadecimal codes for the colors. Minimum of 8 items and maximum of 20 items.
  final pulumi.Input<List<String>?>? colors,

  /// Hexadecimal code of a color that applies to charts where a lack of data is highlighted.
  final pulumi.Input<String?>? emptyFillColor,

  /// Minimum and maximum hexadecimal codes that describe a color gradient. List of exactly 2 items.
  final pulumi.Input<List<String>?>? minMaxGradients,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colors': ?colors,
      'emptyFillColor': ?emptyFillColor,
      'minMaxGradients': ?minMaxGradients,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colors: pulumi.decodeOptionalInput(
        map['colors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emptyFillColor: pulumi.decodeOptionalInput(
        map['emptyFillColor'],
        pulumi.decodeString,
      ),
      minMaxGradients: pulumi.decodeOptionalInput(
        map['minMaxGradients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
