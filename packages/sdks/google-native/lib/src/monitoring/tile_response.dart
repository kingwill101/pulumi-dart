// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_response.dart';

/// A single tile in the mosaic. The placement and size of the tile are configurable.
class const TileResponse({
  /// The height of the tile, measured in grid blocks. Tiles must have a minimum height of 1.
  required final pulumi.Input<int> height,

  /// The informational widget contained in the tile. For example an XyChart.
  required final pulumi.Input<WidgetResponse> widget,

  /// The width of the tile, measured in grid blocks. Tiles must have a minimum width of 1.
  required final pulumi.Input<int> width,

  /// The zero-indexed position of the tile in grid blocks relative to the left edge of the grid. Tiles must be contained within the specified number of columns. x_pos cannot be negative.
  required final pulumi.Input<int> xPos,

  /// The zero-indexed position of the tile in grid blocks relative to the top edge of the grid. y_pos cannot be negative.
  required final pulumi.Input<int> yPos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'height': height,
      'widget':
          pulumi.Input.mapInputValue<WidgetResponse, Map<String, dynamic>>(
            widget,
            (value) => value.toMap(),
          ),
      'width': width,
      'xPos': xPos,
      'yPos': yPos,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeInput(map['height'], pulumi.decodeInt),
      widget: pulumi.decodeObjectInput(map['widget'], WidgetResponse.fromMap),
      width: pulumi.decodeInput(map['width'], pulumi.decodeInt),
      xPos: pulumi.decodeInput(map['xPos'], pulumi.decodeInt),
      yPos: pulumi.decodeInput(map['yPos'], pulumi.decodeInt),
    );
  }
}
