import 'package:pulumi/pulumi.dart' as pulumi;

/// The precision for the time and date that the stream was created.
enum KinesisStreamSpecificationApproximateCreationDateTimePrecision(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  mICROSECOND("MICROSECOND"),
  mILLISECOND("MILLISECOND");

  static KinesisStreamSpecificationApproximateCreationDateTimePrecision
  fromValue(String value) => switch (value) {
    "MICROSECOND" => .mICROSECOND,
    "MILLISECOND" => .mILLISECOND,
    _ => throw ArgumentError(
      'Unknown KinesisStreamSpecificationApproximateCreationDateTimePrecision value: $value',
    ),
  };
}
