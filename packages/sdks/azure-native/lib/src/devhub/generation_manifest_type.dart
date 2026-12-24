import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the type of manifests to be generated.
enum GenerationManifestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHelm("helm"),
  valueKube("kube");

  static GenerationManifestType fromValue(String value) => switch (value) {
    "helm" => .valueHelm,
    "kube" => .valueKube,
    _ => throw ArgumentError('Unknown GenerationManifestType value: $value'),
  };
}
