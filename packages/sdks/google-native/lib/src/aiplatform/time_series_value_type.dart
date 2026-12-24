import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. Type of TensorboardTimeSeries value.
enum TimeSeriesValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTypeUnspecified("VALUE_TYPE_UNSPECIFIED"),
  scalar("SCALAR"),
  tensor("TENSOR"),
  blobSequence("BLOB_SEQUENCE");

  static TimeSeriesValueType fromValue(String value) => switch (value) {
    "VALUE_TYPE_UNSPECIFIED" => .valueTypeUnspecified,
    "SCALAR" => .scalar,
    "TENSOR" => .tensor,
    "BLOB_SEQUENCE" => .blobSequence,
    _ => throw ArgumentError('Unknown TimeSeriesValueType value: $value'),
  };
}
