// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info_storage_info_ebs_storage_info.dart';

class const ClusterBrokerNodeGroupInfoStorageInfo({
  /// Configuration block that contains EBS volume information. See `ebsStorageInfo` Block below.
  final pulumi.Input<ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo?>?
  ebsStorageInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ebsStorageInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo,
            Map<String, dynamic>
          >(ebsStorageInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsStorageInfo: pulumi.decodeOptionalObjectInput(
        map['ebsStorageInfo'],
        ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo.fromMap,
      ),
    );
  }
}
