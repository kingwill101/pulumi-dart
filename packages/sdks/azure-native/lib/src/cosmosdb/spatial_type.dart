import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the spatial type of index.
enum SpatialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePoint("Point"),
  valueLineString("LineString"),
  valuePolygon("Polygon"),
  valueMultiPolygon("MultiPolygon");

  static SpatialType fromValue(String value) => switch (value) {
    "Point" => .valuePoint,
    "LineString" => .valueLineString,
    "Polygon" => .valuePolygon,
    "MultiPolygon" => .valueMultiPolygon,
    _ => throw ArgumentError('Unknown SpatialType value: $value'),
  };
}
