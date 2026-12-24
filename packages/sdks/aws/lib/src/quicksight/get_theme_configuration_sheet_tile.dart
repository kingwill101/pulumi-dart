// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_theme_configuration_sheet_tile_border.dart';

class const GetThemeConfigurationSheetTile({
  /// Border around a tile. See border.
  required final pulumi.Input<List<GetThemeConfigurationSheetTileBorder>>
  borders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'borders':
          pulumi.Input.mapInputValue<
            List<GetThemeConfigurationSheetTileBorder>,
            List<Map<String, dynamic>>
          >(
            borders,
            (value) =>
                pulumi.Input.encodeList<
                  GetThemeConfigurationSheetTileBorder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      borders: pulumi.decodeInput(
        map['borders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetThemeConfigurationSheetTileBorder.fromMap,
        ),
      ),
    );
  }
}
