import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the key source.
enum KeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftBatch("Microsoft.Batch"),
  microsoftKeyVault("Microsoft.KeyVault");

  static KeySource fromValue(String value) => switch (value) {
    "Microsoft.Batch" => .microsoftBatch,
    "Microsoft.KeyVault" => .microsoftKeyVault,
    _ => throw ArgumentError('Unknown KeySource value: $value'),
  };
}
