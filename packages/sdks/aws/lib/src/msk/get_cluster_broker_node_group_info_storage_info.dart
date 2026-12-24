// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info_storage_info_ebs_storage_info.dart';

class const GetClusterBrokerNodeGroupInfoStorageInfo({
  /// EBS storage information. See `ebsStorageInfo` Block for details.
  required final pulumi.Input<
    List<GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo>
  >
  ebsStorageInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ebsStorageInfos':
          pulumi.Input.mapInputValue<
            List<GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo>,
            List<Map<String, dynamic>>
          >(
            ebsStorageInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsStorageInfos: pulumi.decodeInput(
        map['ebsStorageInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfo.fromMap,
        ),
      ),
    );
  }
}
