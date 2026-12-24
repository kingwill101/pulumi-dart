// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration_sheet_tile.dart';
import 'theme_configuration_sheet_tile_layout.dart';

class const ThemeConfigurationSheet({
  /// Display options for tiles. See tile.
  final pulumi.Input<ThemeConfigurationSheetTile?>? tile,

  /// Layout options for tiles. See tile_layout.
  final pulumi.Input<ThemeConfigurationSheetTileLayout?>? tileLayout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tile':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationSheetTile,
            Map<String, dynamic>
          >(tile, (value) => value.toMap()),
      'tileLayout':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationSheetTileLayout,
            Map<String, dynamic>
          >(tileLayout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tile: pulumi.decodeOptionalObjectInput(
        map['tile'],
        ThemeConfigurationSheetTile.fromMap,
      ),
      tileLayout: pulumi.decodeOptionalObjectInput(
        map['tileLayout'],
        ThemeConfigurationSheetTileLayout.fromMap,
      ),
    );
  }
}
