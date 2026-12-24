// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration_data_color_palette.dart';
import 'theme_configuration_sheet.dart';
import 'theme_configuration_typography.dart';
import 'theme_configuration_ui_color_palette.dart';

class const ThemeConfiguration({
  /// Color properties that apply to chart data colors. See data_color_palette.
  final pulumi.Input<ThemeConfigurationDataColorPalette?>? dataColorPalette,

  /// Display options related to sheets. See sheet.
  final pulumi.Input<ThemeConfigurationSheet?>? sheet,

  /// Typography options. See typography.
  final pulumi.Input<ThemeConfigurationTypography?>? typography,

  /// Color properties that apply to the UI and to charts, excluding the colors that apply to data. See ui_color_palette.
  final pulumi.Input<ThemeConfigurationUiColorPalette?>? uiColorPalette,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataColorPalette':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationDataColorPalette,
            Map<String, dynamic>
          >(dataColorPalette, (value) => value.toMap()),
      'sheet':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationSheet,
            Map<String, dynamic>
          >(sheet, (value) => value.toMap()),
      'typography':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationTypography,
            Map<String, dynamic>
          >(typography, (value) => value.toMap()),
      'uiColorPalette':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationUiColorPalette,
            Map<String, dynamic>
          >(uiColorPalette, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataColorPalette: pulumi.decodeOptionalObjectInput(
        map['dataColorPalette'],
        ThemeConfigurationDataColorPalette.fromMap,
      ),
      sheet: pulumi.decodeOptionalObjectInput(
        map['sheet'],
        ThemeConfigurationSheet.fromMap,
      ),
      typography: pulumi.decodeOptionalObjectInput(
        map['typography'],
        ThemeConfigurationTypography.fromMap,
      ),
      uiColorPalette: pulumi.decodeOptionalObjectInput(
        map['uiColorPalette'],
        ThemeConfigurationUiColorPalette.fromMap,
      ),
    );
  }
}
