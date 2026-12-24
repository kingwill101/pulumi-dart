import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of host the Custom Locations is referencing (Kubernetes, etc...).
enum HostType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kubernetes("Kubernetes");

  static HostType fromValue(String value) => switch (value) {
    "Kubernetes" => .kubernetes,
    _ => throw ArgumentError('Unknown HostType value: $value'),
  };
}
