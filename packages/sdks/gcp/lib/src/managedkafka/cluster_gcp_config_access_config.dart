// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_gcp_config_access_config_network_config.dart';
import 'cluster_gcp_config_access_config_public_cluster_config.dart';

class const ClusterGcpConfigAccessConfig({
  /// Virtual Private Cloud (VPC) subnets where IP addresses for the Kafka cluster are allocated. To make the cluster available in a VPC, you must specify at least one `networkConfigs` block. Max of 10 subnets per cluster. Additional subnets may be specified with additional `networkConfigs` blocks.
  /// Structure is documented below.
  required final pulumi.Input<List<ClusterGcpConfigAccessConfigNetworkConfig>>
  networkConfigs,

  /// Public connection configuration for the Kafka cluster.
  /// Structure is documented below.
  final pulumi.Input<ClusterGcpConfigAccessConfigPublicClusterConfig?>?
  publicClusterConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkConfigs':
          pulumi.Input.mapInputValue<
            List<ClusterGcpConfigAccessConfigNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            networkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterGcpConfigAccessConfigNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterGcpConfigAccessConfigPublicClusterConfig,
            Map<String, dynamic>
          >(publicClusterConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkConfigs: pulumi.decodeInput(
        map['networkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterGcpConfigAccessConfigNetworkConfig.fromMap,
        ),
      ),
      publicClusterConfig: pulumi.decodeOptionalObjectInput(
        map['publicClusterConfig'],
        ClusterGcpConfigAccessConfigPublicClusterConfig.fromMap,
      ),
    );
  }
}
