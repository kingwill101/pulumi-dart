// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_state_info_update_info.dart';

class const GetClusterStateInfo({
  /// A nested object resource.
  required final pulumi.Input<List<GetClusterStateInfoUpdateInfo>> updateInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateInfos':
          pulumi.Input.mapInputValue<
            List<GetClusterStateInfoUpdateInfo>,
            List<Map<String, dynamic>>
          >(
            updateInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterStateInfoUpdateInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateInfos: pulumi.decodeInput(
        map['updateInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterStateInfoUpdateInfo.fromMap,
        ),
      ),
    );
  }
}
