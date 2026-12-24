import 'package:pulumi/pulumi.dart' as pulumi;

/// Linked service reference type.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linkedServiceReference("LinkedServiceReference");

  static Type fromValue(String value) => switch (value) {
    "LinkedServiceReference" => .linkedServiceReference,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
