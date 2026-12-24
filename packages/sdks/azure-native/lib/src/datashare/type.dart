import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity Type
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned");

  static Type fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
