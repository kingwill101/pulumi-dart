import 'package:pulumi/pulumi.dart' as pulumi;

/// The index type of the vector. Currently, flat, diskANN, and quantizedFlat are supported.
enum VectorIndexType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFlat("flat"),
  valueDiskANN("diskANN"),
  valueQuantizedFlat("quantizedFlat");

  static VectorIndexType fromValue(String value) => switch (value) {
    "flat" => .valueFlat,
    "diskANN" => .valueDiskANN,
    "quantizedFlat" => .valueQuantizedFlat,
    _ => throw ArgumentError('Unknown VectorIndexType value: $value'),
  };
}
