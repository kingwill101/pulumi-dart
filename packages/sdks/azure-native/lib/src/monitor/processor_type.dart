import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of processor.
enum ProcessorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  batch("Batch");

  static ProcessorType fromValue(String value) => switch (value) {
    "Batch" => .batch,
    _ => throw ArgumentError('Unknown ProcessorType value: $value'),
  };
}
