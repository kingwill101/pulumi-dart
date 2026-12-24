import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the type of manifests within the repository.
enum ManifestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHelm("helm"),
  valueKube("kube");

  static ManifestType fromValue(String value) => switch (value) {
    "helm" => .valueHelm,
    "kube" => .valueKube,
    _ => throw ArgumentError('Unknown ManifestType value: $value'),
  };
}
