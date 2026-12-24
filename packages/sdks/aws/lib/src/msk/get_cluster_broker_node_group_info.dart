// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info_connectivity_info.dart';
import 'get_cluster_broker_node_group_info_storage_info.dart';

class const GetClusterBrokerNodeGroupInfo({
  /// Distribution of broker nodes across Availability Zones.
  required final pulumi.Input<String> azDistribution,

  /// List of subnets to connect to in the client VPC.
  required final pulumi.Input<List<String>> clientSubnets,

  /// Information about the cluster access configuration. See `connectivityInfo` Block for details.
  required final pulumi.Input<
    List<GetClusterBrokerNodeGroupInfoConnectivityInfo>
  >
  connectivityInfos,

  /// Instance type used for the broker nodes.
  required final pulumi.Input<String> instanceType,

  /// List of security groups to associate with the elastic network interfaces to control who can communicate with the cluster.
  required final pulumi.Input<List<String>> securityGroups,

  /// Storage information for the broker nodes. See `storageInfo` Block for details.
  required final pulumi.Input<List<GetClusterBrokerNodeGroupInfoStorageInfo>>
  storageInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azDistribution': azDistribution,
      'clientSubnets': clientSubnets,
      'connectivityInfos':
          pulumi.Input.mapInputValue<
            List<GetClusterBrokerNodeGroupInfoConnectivityInfo>,
            List<Map<String, dynamic>>
          >(
            connectivityInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoConnectivityInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
      'securityGroups': securityGroups,
      'storageInfos':
          pulumi.Input.mapInputValue<
            List<GetClusterBrokerNodeGroupInfoStorageInfo>,
            List<Map<String, dynamic>>
          >(
            storageInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoStorageInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azDistribution: pulumi.decodeInput(
        map['azDistribution'],
        pulumi.decodeString,
      ),
      clientSubnets: pulumi.decodeInput(
        map['clientSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectivityInfos: pulumi.decodeInput(
        map['connectivityInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoConnectivityInfo.fromMap,
        ),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageInfos: pulumi.decodeInput(
        map['storageInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoStorageInfo.fromMap,
        ),
      ),
    );
  }
}
