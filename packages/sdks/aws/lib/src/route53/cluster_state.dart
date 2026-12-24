// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_endpoint.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// ARN of the cluster
  final pulumi.Input<String?>? arn,

  /// List of 5 endpoints in 5 regions that can be used to talk to the cluster. See below.
  final pulumi.Input<List<ClusterClusterEndpoint>?>? clusterEndpoints,

  /// Unique name describing the cluster.
  final pulumi.Input<String?>? name,

  /// Network type of cluster. Valid values are `IPV4` and `DUALSTACK`. Defaults to `IPV4`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? networkType,

  /// Status of cluster. `PENDING` when it is being created, `PENDING_DELETION` when it is being deleted and `DEPLOYED` otherwise.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterEndpoint>,
            List<Map<String, dynamic>>
          >(
            clusterEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'networkType': ?networkType,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterEndpoints: pulumi.decodeOptionalInput(
        map['clusterEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterClusterEndpoint.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
