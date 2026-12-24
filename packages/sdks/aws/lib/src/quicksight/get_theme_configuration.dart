// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_theme_configuration_data_color_palette.dart';
import 'get_theme_configuration_sheet.dart';
import 'get_theme_configuration_typography.dart';
import 'get_theme_configuration_ui_color_palette.dart';

class const GetThemeConfiguration({
  /// Color properties that apply to chart data colors. See data_color_palette.
  required final pulumi.Input<List<GetThemeConfigurationDataColorPalette>>
  dataColorPalettes,

  /// Display options related to sheets. See sheet.
  required final pulumi.Input<List<GetThemeConfigurationSheet>> sheets,

  /// Typography options. See typography.
  required final pulumi.Input<List<GetThemeConfigurationTypography>>
  typographies,

  /// Color properties that apply to the UI and to charts, excluding the colors that apply to data. See ui_color_palette.
  required final pulumi.Input<List<GetThemeConfigurationUiColorPalette>>
  uiColorPalettes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataColorPalettes':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationDataColorPalette>,
            List<Map<String, dynamic>>
          >(
            dataColorPalettes,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationDataColorPalette,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sheets':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationSheet>,
            List<Map<String, dynamic>>
          >(
            sheets,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationSheet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'typographies':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationTypography>,
            List<Map<String, dynamic>>
          >(
            typographies,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationTypography,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uiColorPalettes':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationUiColorPalette>,
            List<Map<String, dynamic>>
          >(
            uiColorPalettes,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationUiColorPalette,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataColorPalettes: pulumi.decodeInput(
        map['dataColorPalettes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationDataColorPalette.fromMap,
        ),
      ),
      sheets: pulumi.decodeInput(
        map['sheets'],
        (value) =>
            pulumi.decodeObjectList(value, GetThemeConfigurationSheet.fromMap),
      ),
      typographies: pulumi.decodeInput(
        map['typographies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationTypography.fromMap,
        ),
      ),
      uiColorPalettes: pulumi.decodeInput(
        map['uiColorPalettes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationUiColorPalette.fromMap,
        ),
      ),
    );
  }
}
