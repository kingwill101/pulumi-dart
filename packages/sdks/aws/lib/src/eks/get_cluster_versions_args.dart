// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eks_get_cluster_versions_get_cluster_versions_args_doc}
/// Arguments for getClusterVersions.
/// {@endtemplate}
/// {@macro pulumi_eks_get_cluster_versions_get_cluster_versions_args_doc}
class const GetClusterVersionsArgs({
  /// Type of clusters to filter by.
  /// Currently, the only valid value is `eks`.
  final pulumi.Input<String?>? clusterType,
  final pulumi.Input<List<String>?>? clusterVersionsOnlies,

  /// Whether to show only the default versions of Kubernetes supported by EKS.
  final pulumi.Input<bool?>? defaultOnly,

  /// Whether to include all kubernetes versions in the response.
  final pulumi.Input<bool?>? includeAll,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the EKS cluster versions to list.
  /// Valid values are `STANDARD_SUPPORT` or `UNSUPPORTED` or `EXTENDED_SUPPORT`.
  final pulumi.Input<String?>? versionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterType': ?clusterType,
      'clusterVersionsOnlies': ?clusterVersionsOnlies,
      'defaultOnly': ?defaultOnly,
      'includeAll': ?includeAll,
      'region': ?region,
      'versionStatus': ?versionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        pulumi.decodeString,
      ),
      clusterVersionsOnlies: pulumi.decodeOptionalInput(
        map['clusterVersionsOnlies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultOnly: pulumi.decodeOptionalInput(
        map['defaultOnly'],
        pulumi.decodeBool,
      ),
      includeAll: pulumi.decodeOptionalInput(
        map['includeAll'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      versionStatus: pulumi.decodeOptionalInput(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
