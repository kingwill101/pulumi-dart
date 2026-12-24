// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_theme_configuration_typography_font_family.dart';

class const GetThemeConfigurationTypography({
  /// List of font families. Maximum number of 5 items. See font_families.
  required final pulumi.Input<List<GetThemeConfigurationTypographyFontFamily>>
  fontFamilies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fontFamilies':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationTypographyFontFamily>,
            List<Map<String, dynamic>>
          >(
            fontFamilies,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationTypographyFontFamily,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fontFamilies: pulumi.decodeInput(
        map['fontFamilies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationTypographyFontFamily.fromMap,
        ),
      ),
    );
  }
}
