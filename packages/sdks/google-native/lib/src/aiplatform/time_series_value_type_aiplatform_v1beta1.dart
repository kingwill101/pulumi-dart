import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. Type of TensorboardTimeSeries value.
enum TimeSeriesValueTypeAiplatformV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTypeUnspecified("VALUE_TYPE_UNSPECIFIED"),
  scalar("SCALAR"),
  tensor("TENSOR"),
  blobSequence("BLOB_SEQUENCE");

  static TimeSeriesValueTypeAiplatformV1beta1 fromValue(String value) =>
      switch (value) {
        "VALUE_TYPE_UNSPECIFIED" => .valueTypeUnspecified,
        "SCALAR" => .scalar,
        "TENSOR" => .tensor,
        "BLOB_SEQUENCE" => .blobSequence,
        _ => throw ArgumentError(
          'Unknown TimeSeriesValueTypeAiplatformV1beta1 value: $value',
        ),
      };
}
