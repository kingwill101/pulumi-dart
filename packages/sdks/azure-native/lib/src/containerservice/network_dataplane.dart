import 'package:pulumi/pulumi.dart' as pulumi;

/// Network dataplane used in the Kubernetes cluster.
enum NetworkDataplane(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzure("azure"),
  valueCilium("cilium");

  static NetworkDataplane fromValue(String value) => switch (value) {
    "azure" => .valueAzure,
    "cilium" => .valueCilium,
    _ => throw ArgumentError('Unknown NetworkDataplane value: $value'),
  };
}
