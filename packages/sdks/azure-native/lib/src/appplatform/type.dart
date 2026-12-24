import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the underlying resource to mount as a persistent disk.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureFileVolume("AzureFileVolume");

  static Type fromValue(String value) => switch (value) {
    "AzureFileVolume" => .valueAzureFileVolume,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
