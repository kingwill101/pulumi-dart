import 'package:pulumi/pulumi.dart' as pulumi;

/// Action if Kubernetes namespace with same name already exists.
enum AdoptionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNever("Never"),
  valueIfIdentical("IfIdentical"),
  valueAlways("Always");

  static AdoptionPolicy fromValue(String value) => switch (value) {
    "Never" => .valueNever,
    "IfIdentical" => .valueIfIdentical,
    "Always" => .valueAlways,
    _ => throw ArgumentError('Unknown AdoptionPolicy value: $value'),
  };
}
