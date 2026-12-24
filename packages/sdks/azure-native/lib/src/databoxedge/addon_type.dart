import 'package:pulumi/pulumi.dart' as pulumi;

/// Addon type.
enum AddonType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIotEdge("IotEdge"),
  valueArcForKubernetes("ArcForKubernetes");

  static AddonType fromValue(String value) => switch (value) {
    "IotEdge" => .valueIotEdge,
    "ArcForKubernetes" => .valueArcForKubernetes,
    _ => throw ArgumentError('Unknown AddonType value: $value'),
  };
}
