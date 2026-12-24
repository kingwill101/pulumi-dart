// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget.dart';

/// A single tile in the mosaic. The placement and size of the tile are configurable.
class const Tile({
  /// The height of the tile, measured in grid blocks. Tiles must have a minimum height of 1.
  final pulumi.Input<int?>? height,

  /// The informational widget contained in the tile. For example an XyChart.
  final pulumi.Input<Widget?>? widget,

  /// The width of the tile, measured in grid blocks. Tiles must have a minimum width of 1.
  final pulumi.Input<int?>? width,

  /// The zero-indexed position of the tile in grid blocks relative to the left edge of the grid. Tiles must be contained within the specified number of columns. x_pos cannot be negative.
  final pulumi.Input<int?>? xPos,

  /// The zero-indexed position of the tile in grid blocks relative to the top edge of the grid. y_pos cannot be negative.
  final pulumi.Input<int?>? yPos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'height': ?height,
      'widget':
          ?pulumi.Input.mapOptionalInputValue<Widget, Map<String, dynamic>>(
            widget,
            (value) => value.toMap(),
          ),
      'width': ?width,
      'xPos': ?xPos,
      'yPos': ?yPos,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeInt),
      widget: pulumi.decodeOptionalObjectInput(map['widget'], Widget.fromMap),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeInt),
      xPos: pulumi.decodeOptionalInput(map['xPos'], pulumi.decodeInt),
      yPos: pulumi.decodeOptionalInput(map['yPos'], pulumi.decodeInt),
    );
  }
}
