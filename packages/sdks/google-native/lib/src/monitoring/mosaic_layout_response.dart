// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tile_response.dart';

/// A mosaic layout divides the available space into a grid of blocks, and overlays the grid with tiles. Unlike GridLayout, tiles may span multiple grid blocks and can be placed at arbitrary locations in the grid.
class const MosaicLayoutResponse({
  /// The number of columns in the mosaic grid. The number of columns must be between 1 and 12, inclusive.
  required final pulumi.Input<int> columns,

  /// The tiles to display.
  required final pulumi.Input<List<TileResponse>> tiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': columns,
      'tiles':
          pulumi.Input.mapInputValue<
            List<TileResponse>,
            List<Map<String, dynamic>>
          >(
            tiles,
            (value) =>
                pulumi.Input.encodeList<TileResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(map['columns'], pulumi.decodeInt),
      tiles: pulumi.decodeInput(
        map['tiles'],
        (value) => pulumi.decodeObjectList(value, TileResponse.fromMap),
      ),
    );
  }
}
