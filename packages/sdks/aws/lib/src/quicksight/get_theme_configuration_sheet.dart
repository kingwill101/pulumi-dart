// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_theme_configuration_sheet_tile.dart';
import 'get_theme_configuration_sheet_tile_layout.dart';

class const GetThemeConfigurationSheet({
  /// Layout options for tiles. See tile_layout.
  required final pulumi.Input<List<GetThemeConfigurationSheetTileLayout>>
  tileLayouts,

  /// Display options for tiles. See tile.
  required final pulumi.Input<List<GetThemeConfigurationSheetTile>> tiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tileLayouts':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationSheetTileLayout>,
            List<Map<String, dynamic>>
          >(
            tileLayouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationSheetTileLayout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tiles':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationSheetTile>,
            List<Map<String, dynamic>>
          >(
            tiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationSheetTile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tileLayouts: pulumi.decodeInput(
        map['tileLayouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationSheetTileLayout.fromMap,
        ),
      ),
      tiles: pulumi.decodeInput(
        map['tiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationSheetTile.fromMap,
        ),
      ),
    );
  }
}
