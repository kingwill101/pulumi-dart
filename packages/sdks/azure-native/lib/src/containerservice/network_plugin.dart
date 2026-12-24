import 'package:pulumi/pulumi.dart' as pulumi;

/// Network plugin used for building the Kubernetes network.
enum NetworkPlugin(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzure("azure"),
  valueKubenet("kubenet"),
  valueNone("none");

  static NetworkPlugin fromValue(String value) => switch (value) {
    "azure" => .valueAzure,
    "kubenet" => .valueKubenet,
    "none" => .valueNone,
    _ => throw ArgumentError('Unknown NetworkPlugin value: $value'),
  };
}
