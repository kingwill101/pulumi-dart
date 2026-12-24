// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stretched_cluster_config.dart';

/// {@template pulumi_vmwareengine_v1_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_cluster_args_doc}
class const ClusterArgs({
  /// Required. The user-provided identifier of the new `Cluster`. This identifier must be unique among clusters within the parent and becomes the final token in the name URI. The identifier must meet the following requirements: * Only contains 1-63 alphanumeric characters and hyphens * Begins with an alphabetical character * Ends with a non-hyphen character * Not formatted as a UUID * Complies with [RFC 1034](https://datatracker.ietf.org/doc/html/rfc1034) (section 3.5)
  required final pulumi.Input<String> clusterId,
  final pulumi.Input<String?>? location,

  /// The map of cluster node types in this cluster, where the key is canonical identifier of the node type (corresponds to the `NodeType`).
  required final pulumi.Input<Map<String, String>> nodeTypeConfigs,
  required final pulumi.Input<String> privateCloudId,
  final pulumi.Input<String?>? project,

  /// Optional. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional. Configuration of a stretched cluster. Required for clusters that belong to a STRETCHED private cloud.
  final pulumi.Input<StretchedClusterConfig?>? stretchedClusterConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'location': ?location,
      'nodeTypeConfigs': nodeTypeConfigs,
      'privateCloudId': privateCloudId,
      'project': ?project,
      'requestId': ?requestId,
      'stretchedClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StretchedClusterConfig,
            Map<String, dynamic>
          >(stretchedClusterConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      nodeTypeConfigs: pulumi.decodeInput(
        map['nodeTypeConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      stretchedClusterConfig: pulumi.decodeOptionalObjectInput(
        map['stretchedClusterConfig'],
        StretchedClusterConfig.fromMap,
      ),
    );
  }
}
