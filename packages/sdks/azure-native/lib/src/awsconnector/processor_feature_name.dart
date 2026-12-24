import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the processor feature. Valid names are ``coreCount`` and ``threadsPerCore``.
enum ProcessorFeatureName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  coreCount("coreCount"),
  threadsPerCore("threadsPerCore");

  static ProcessorFeatureName fromValue(String value) => switch (value) {
    "coreCount" => .coreCount,
    "threadsPerCore" => .threadsPerCore,
    _ => throw ArgumentError('Unknown ProcessorFeatureName value: $value'),
  };
}
