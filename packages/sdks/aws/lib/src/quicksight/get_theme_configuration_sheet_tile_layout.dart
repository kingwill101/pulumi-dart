// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_theme_configuration_sheet_tile_layout_gutter.dart';
import 'get_theme_configuration_sheet_tile_layout_margin.dart';

class const GetThemeConfigurationSheetTileLayout({
  /// Gutter settings that apply between tiles. See gutter.
  required final pulumi.Input<List<GetThemeConfigurationSheetTileLayoutGutter>>
  gutters,

  /// Margin settings that apply around the outside edge of sheets. See margin.
  required final pulumi.Input<List<GetThemeConfigurationSheetTileLayoutMargin>>
  margins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gutters':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationSheetTileLayoutGutter>,
            List<Map<String, dynamic>>
          >(
            gutters,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationSheetTileLayoutGutter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'margins':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationSheetTileLayoutMargin>,
            List<Map<String, dynamic>>
          >(
            margins,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationSheetTileLayoutMargin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gutters: pulumi.decodeInput(
        map['gutters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationSheetTileLayoutGutter.fromMap,
        ),
      ),
      margins: pulumi.decodeInput(
        map['margins'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationSheetTileLayoutMargin.fromMap,
        ),
      ),
    );
  }
}
