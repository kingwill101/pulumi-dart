import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a supported Fabric/Infra. (AKSEdge etc...).
enum Distro(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aKSEdge("AKSEdge");

  static Distro fromValue(String value) => switch (value) {
    "AKSEdge" => .aKSEdge,
    _ => throw ArgumentError('Unknown Distro value: $value'),
  };
}
