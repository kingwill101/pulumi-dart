// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration_sheet_tile_border.dart';

class const ThemeConfigurationSheetTile({
  /// Border around a tile. See border.
  final pulumi.Input<ThemeConfigurationSheetTileBorder?>? border,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'border':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfigurationSheetTileBorder,
            Map<String, dynamic>
          >(border, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      border: pulumi.decodeOptionalObjectInput(
        map['border'],
        ThemeConfigurationSheetTileBorder.fromMap,
      ),
    );
  }
}
