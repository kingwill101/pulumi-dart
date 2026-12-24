// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_state_info_update_info.dart';

class const GetInstanceStateInfo({
  /// Represents information about instance with state UPDATING.
  required final pulumi.Input<List<GetInstanceStateInfoUpdateInfo>> updateInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateInfos':
          pulumi.Input.mapInputValue<
            List<GetInstanceStateInfoUpdateInfo>,
            List<Map<String, dynamic>>
          >(
            updateInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceStateInfoUpdateInfo,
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
          GetInstanceStateInfoUpdateInfo.fromMap,
        ),
      ),
    );
  }
}
