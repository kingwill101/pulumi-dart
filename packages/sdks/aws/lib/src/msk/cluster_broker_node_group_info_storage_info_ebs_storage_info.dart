// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info_storage_info_ebs_storage_info_provisioned_throughput.dart';

class const ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo({
  /// Configuration block that contains EBS volume provisioned throughput information. To provision storage throughput, you must choose broker type kafka.m5.4xlarge or larger. See `provisionedThroughput` Block below.
  final pulumi.Input<
    ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput?
  >?
  provisionedThroughput,

  /// Size in GiB of the EBS volume for the data drive on each broker node. Minimum value of `1` and maximum value of `16384`.
  final pulumi.Input<int?>? volumeSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisionedThroughput':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput,
            Map<String, dynamic>
          >(provisionedThroughput, (value) => value.toMap()),
      'volumeSize': ?volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisionedThroughput: pulumi.decodeOptionalObjectInput(
        map['provisionedThroughput'],
        ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput
            .fromMap,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
