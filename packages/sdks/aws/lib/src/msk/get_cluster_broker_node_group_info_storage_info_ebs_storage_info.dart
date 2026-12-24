// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info_storage_info_ebs_storage_info_provisioned_throughput.dart';

class const GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo({
  /// Provisioned throughput configuration. See `provisionedThroughput` Block for details.
  required final pulumi.Input<
    List<
      GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput
    >
  >
  provisionedThroughputs,

  /// Size in GiB of the EBS volume for the data drive on each broker node.
  required final pulumi.Input<int> volumeSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisionedThroughputs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput
            >,
            List<Map<String, dynamic>>
          >(
            provisionedThroughputs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeSize': volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisionedThroughputs: pulumi.decodeInput(
        map['provisionedThroughputs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput
              .fromMap,
        ),
      ),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
    );
  }
}
