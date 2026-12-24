// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration_typography_font_family.dart';

class const ThemeConfigurationTypography({
  /// List of font families. Maximum number of 5 items. See font_families.
  final pulumi.Input<List<ThemeConfigurationTypographyFontFamily>?>?
  fontFamilies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fontFamilies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThemeConfigurationTypographyFontFamily>,
            List<Map<String, dynamic>>
          >(
            fontFamilies,
            (value) =>
                pulumi.Input.encodeList<
                  ThemeConfigurationTypographyFontFamily,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fontFamilies: pulumi.decodeOptionalInput(
        map['fontFamilies'],
        (value) => pulumi.decodeObjectList(
          value,
          ThemeConfigurationTypographyFontFamily.fromMap,
        ),
      ),
    );
  }
}
