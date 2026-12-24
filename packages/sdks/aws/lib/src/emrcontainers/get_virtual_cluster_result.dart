// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_cluster_container_provider.dart';

/// Result data returned by getVirtualCluster.
class const GetVirtualClusterResult({
  /// ARN of the cluster.
  final String? arn,

  /// Nested attribute containing information about the underlying container provider (EKS cluster) for your EMR Containers cluster.
  final List<GetVirtualClusterContainerProvider>? containerProviders,

  /// Unix epoch time stamp in seconds for when the cluster was created.
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the cluster.
  final String? name,
  final String? region,

  /// Status of the EKS cluster. One of `RUNNING`, `TERMINATING`, `TERMINATED`, `ARRESTED`.
  final String? state,

  /// Key-value mapping of resource tags.
  final Map<String, String>? tags,
  final String? virtualClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'containerProviders': ?switch (containerProviders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualClusterContainerProvider,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'virtualClusterId': ?virtualClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      containerProviders: pulumi.decodeOptional(
        map['containerProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualClusterContainerProvider.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualClusterId: pulumi.decodeOptional(
        map['virtualClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
