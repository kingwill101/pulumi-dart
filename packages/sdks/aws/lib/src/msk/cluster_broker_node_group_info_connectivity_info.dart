// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info_connectivity_info_public_access.dart';
import 'cluster_broker_node_group_info_connectivity_info_vpc_connectivity.dart';

class const ClusterBrokerNodeGroupInfoConnectivityInfo({
  /// Network type of the cluster. Valid values are: `IPV4` or `DUAL`. Default value: `IPV4`. Only updating from `IPV4` to `DUAL` is allowed.
  final pulumi.Input<String?>? networkType,

  /// Access control settings for brokers. See `publicAccess` Block below.
  final pulumi.Input<ClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess?>?
  publicAccess,

  /// VPC connectivity access control for brokers. See `vpcConnectivity` Block below.
  final pulumi.Input<
    ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity?
  >?
  vpcConnectivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkType': ?networkType,
      'publicAccess':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess,
            Map<String, dynamic>
          >(publicAccess, (value) => value.toMap()),
      'vpcConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity,
            Map<String, dynamic>
          >(vpcConnectivity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      publicAccess: pulumi.decodeOptionalObjectInput(
        map['publicAccess'],
        ClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess.fromMap,
      ),
      vpcConnectivity: pulumi.decodeOptionalObjectInput(
        map['vpcConnectivity'],
        ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity.fromMap,
      ),
    );
  }
}
