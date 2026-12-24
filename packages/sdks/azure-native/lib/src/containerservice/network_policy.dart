import 'package:pulumi/pulumi.dart' as pulumi;

/// Network policy used for building the Kubernetes network.
enum NetworkPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("none"),
  valueCalico("calico"),
  valueAzure("azure"),
  valueCilium("cilium");

  static NetworkPolicy fromValue(String value) => switch (value) {
    "none" => .valueNone,
    "calico" => .valueCalico,
    "azure" => .valueAzure,
    "cilium" => .valueCilium,
    _ => throw ArgumentError('Unknown NetworkPolicy value: $value'),
  };
}
