// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version.dart';

/// Result data returned by getClusterVersions.
class const GetClusterVersionsResult({
  /// Type of cluster that the version belongs to.
  final String? clusterType,

  /// A list of Kubernetes version information.
  final List<GetClusterVersionsClusterVersion>? clusterVersions,
  final List<String>? clusterVersionsOnlies,
  final bool? defaultOnly,
  final bool? includeAll,
  final String? region,

  /// Status of the EKS cluster version.
  final String? versionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterType': ?clusterType,
      'clusterVersions': ?switch (clusterVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterVersionsClusterVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterVersionsOnlies': ?clusterVersionsOnlies,
      'defaultOnly': ?defaultOnly,
      'includeAll': ?includeAll,
      'region': ?region,
      'versionStatus': ?versionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterType: pulumi.decodeOptional(
        map['clusterType'],
        pulumi.decodeString,
      ),
      clusterVersions: pulumi.decodeOptional(
        map['clusterVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersion.fromMap,
        ),
      ),
      clusterVersionsOnlies: pulumi.decodeOptional(
        map['clusterVersionsOnlies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultOnly: pulumi.decodeOptional(map['defaultOnly'], pulumi.decodeBool),
      includeAll: pulumi.decodeOptional(map['includeAll'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      versionStatus: pulumi.decodeOptional(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
