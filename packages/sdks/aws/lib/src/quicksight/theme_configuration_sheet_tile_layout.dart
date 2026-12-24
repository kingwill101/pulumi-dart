// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration_sheet_tile_layout_gutter.dart';
import 'theme_configuration_sheet_tile_layout_margin.dart';

class const ThemeConfigurationSheetTileLayout({
  /// Gutter settings that apply between tiles. See gutter.
  final pulumi.Input<ThemeConfigurationSheetTileLayoutGutter?>? gutter,

  /// Margin settings that apply around the outside edge of sheets. See margin.
  final pulumi.Input<ThemeConfigurationSheetTileLayoutMargin?>? margin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gutter':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationSheetTileLayoutGutter,
            Map<String, dynamic>
          >(gutter, (value) => value.toMap()),
      'margin':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationSheetTileLayoutMargin,
            Map<String, dynamic>
          >(margin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gutter: pulumi.decodeOptionalObjectInput(
        map['gutter'],
        ThemeConfigurationSheetTileLayoutGutter.fromMap,
      ),
      margin: pulumi.decodeOptionalObjectInput(
        map['margin'],
        ThemeConfigurationSheetTileLayoutMargin.fromMap,
      ),
    );
  }
}
