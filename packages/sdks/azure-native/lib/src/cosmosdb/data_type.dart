import 'package:pulumi/pulumi.dart' as pulumi;

/// The datatype for which the indexing behavior is applied to.
enum DataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("String"),
  valueNumber("Number"),
  valuePoint("Point"),
  valuePolygon("Polygon"),
  valueLineString("LineString"),
  valueMultiPolygon("MultiPolygon");

  static DataType fromValue(String value) => switch (value) {
    "String" => .valueString,
    "Number" => .valueNumber,
    "Point" => .valuePoint,
    "Polygon" => .valuePolygon,
    "LineString" => .valueLineString,
    "MultiPolygon" => .valueMultiPolygon,
    _ => throw ArgumentError('Unknown DataType value: $value'),
  };
}
