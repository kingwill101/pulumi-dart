// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info_connectivity_info.dart';
import 'cluster_broker_node_group_info_storage_info.dart';

class const ClusterBrokerNodeGroupInfo({
  /// Distribution of broker nodes across availability zones ([documentation](https://docs.aws.amazon.com/msk/1.0/apireference/clusters.html#clusters-model-brokerazdistribution)). Currently, the only valid value is `DEFAULT`.
  final pulumi.Input<String?>? azDistribution,

  /// List of subnets to connect to in client VPC ([documentation](https://docs.aws.amazon.com/msk/1.0/apireference/clusters.html#clusters-prop-brokernodegroupinfo-clientsubnets)).
  required final pulumi.Input<List<String>> clientSubnets,

  /// Information about the cluster access configuration. See `connectivityInfo` Block below. For security reasons, you can't turn on public access while creating an MSK cluster. However, you can update an existing cluster to make it publicly accessible. You can also create a new cluster and then update it to make it publicly accessible ([documentation](https://docs.aws.amazon.com/msk/latest/developerguide/public-access.html)).
  final pulumi.Input<ClusterBrokerNodeGroupInfoConnectivityInfo?>?
  connectivityInfo,

  /// Instance type to use for the kafka brokers. For example, `kafka.m5.large`. ([Pricing info](https://aws.amazon.com/msk/pricing/))
  required final pulumi.Input<String> instanceType,

  /// List of the security groups to associate with the elastic network interfaces to control who can communicate with the cluster.
  required final pulumi.Input<List<String>> securityGroups,

  /// Configuration block that contains information about storage volumes attached to MSK broker nodes. See `storageInfo` Block below. This block must not be specified when an Express instance type is specified for `instanceType`.
  final pulumi.Input<ClusterBrokerNodeGroupInfoStorageInfo?>? storageInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azDistribution': ?azDistribution,
      'clientSubnets': clientSubnets,
      'connectivityInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoConnectivityInfo,
            Map<String, dynamic>
          >(connectivityInfo, (value) => value.toMap()),
      'instanceType': instanceType,
      'securityGroups': securityGroups,
      'storageInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoStorageInfo,
            Map<String, dynamic>
          >(storageInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azDistribution: pulumi.decodeOptionalInput(
        map['azDistribution'],
        pulumi.decodeString,
      ),
      clientSubnets: pulumi.decodeInput(
        map['clientSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectivityInfo: pulumi.decodeOptionalObjectInput(
        map['connectivityInfo'],
        ClusterBrokerNodeGroupInfoConnectivityInfo.fromMap,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageInfo: pulumi.decodeOptionalObjectInput(
        map['storageInfo'],
        ClusterBrokerNodeGroupInfoStorageInfo.fromMap,
      ),
    );
  }
}
