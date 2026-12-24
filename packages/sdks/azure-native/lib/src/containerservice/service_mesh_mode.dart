import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of the service mesh.
enum ServiceMeshMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIstio("Istio"),
  valueDisabled("Disabled");

  static ServiceMeshMode fromValue(String value) => switch (value) {
    "Istio" => .valueIstio,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ServiceMeshMode value: $value'),
  };
}
