// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_cluster_gcp_config_access_config_network_config.dart';

class const ConnectClusterGcpConfigAccessConfig({
  /// Virtual Private Cloud (VPC) subnets where IP addresses for the Kafka Connect cluster are allocated. To make the connect cluster available in a VPC, you must specify at least one subnet per network. You must specify between 1 and 10 subnets. Additional subnets may be specified with additional `networkConfigs` blocks.
  /// Structure is documented below.
  required final pulumi.Input<
    List<ConnectClusterGcpConfigAccessConfigNetworkConfig>
  >
  networkConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkConfigs':
          pulumi.Input.mapInputValue<
            List<ConnectClusterGcpConfigAccessConfigNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            networkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectClusterGcpConfigAccessConfigNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkConfigs: pulumi.decodeInput(
        map['networkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectClusterGcpConfigAccessConfigNetworkConfig.fromMap,
        ),
      ),
    );
  }
}
