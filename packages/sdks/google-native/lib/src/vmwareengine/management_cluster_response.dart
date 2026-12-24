// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stretched_cluster_config_response.dart';

/// Management cluster configuration.
class const ManagementClusterResponse({
  /// The user-provided identifier of the new `Cluster`. The identifier must meet the following requirements: * Only contains 1-63 alphanumeric characters and hyphens * Begins with an alphabetical character * Ends with a non-hyphen character * Not formatted as a UUID * Complies with [RFC 1034](https://datatracker.ietf.org/doc/html/rfc1034) (section 3.5)
  required final pulumi.Input<String> clusterId,

  /// The map of cluster node types in this cluster, where the key is canonical identifier of the node type (corresponds to the `NodeType`).
  required final pulumi.Input<Map<String, String>> nodeTypeConfigs,

  /// Optional. Configuration of a stretched cluster. Required for STRETCHED private clouds.
  required final pulumi.Input<StretchedClusterConfigResponse>
  stretchedClusterConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'nodeTypeConfigs': nodeTypeConfigs,
      'stretchedClusterConfig':
          pulumi.Input.mapInputValue<
            StretchedClusterConfigResponse,
            Map<String, dynamic>
          >(stretchedClusterConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      nodeTypeConfigs: pulumi.decodeInput(
        map['nodeTypeConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stretchedClusterConfig: pulumi.decodeObjectInput(
        map['stretchedClusterConfig'],
        StretchedClusterConfigResponse.fromMap,
      ),
    );
  }
}
