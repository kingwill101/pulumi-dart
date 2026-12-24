// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_clusters_filter.dart';

/// Result data returned by getClusters.
class const GetClustersResult({
  /// Set of cluster ARNs of the matched RDS clusters.
  final List<String>? clusterArns,

  /// Set of ARNs of cluster identifiers of the matched RDS clusters.
  final List<String>? clusterIdentifiers,
  final List<GetClustersFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArns': ?clusterArns,
      'clusterIdentifiers': ?clusterIdentifiers,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClustersFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArns: pulumi.decodeOptional(
        map['clusterArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterIdentifiers: pulumi.decodeOptional(
        map['clusterIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetClustersFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
