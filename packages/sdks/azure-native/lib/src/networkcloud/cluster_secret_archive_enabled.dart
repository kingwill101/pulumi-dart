import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator if the specified key vault should be used to archive the secrets of the cluster.
enum ClusterSecretArchiveEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static ClusterSecretArchiveEnabled fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError(
      'Unknown ClusterSecretArchiveEnabled value: $value',
    ),
  };
}
