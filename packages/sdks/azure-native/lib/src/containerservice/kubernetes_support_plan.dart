import 'package:pulumi/pulumi.dart' as pulumi;

/// The support plan for the Managed Cluster. If unspecified, the default is 'KubernetesOfficial'.
enum KubernetesSupportPlan(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKubernetesOfficial("KubernetesOfficial"),
  valueAKSLongTermSupport("AKSLongTermSupport");

  static KubernetesSupportPlan fromValue(String value) => switch (value) {
    "KubernetesOfficial" => .valueKubernetesOfficial,
    "AKSLongTermSupport" => .valueAKSLongTermSupport,
    _ => throw ArgumentError('Unknown KubernetesSupportPlan value: $value'),
  };
}
