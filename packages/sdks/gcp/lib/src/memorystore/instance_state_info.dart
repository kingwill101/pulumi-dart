// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_state_info_update_info.dart';

class const InstanceStateInfo({
  /// (Output)
  /// Represents information about instance with state UPDATING.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceStateInfoUpdateInfo>?>? updateInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceStateInfoUpdateInfo>,
            List<Map<String, dynamic>>
          >(
            updateInfos,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceStateInfoUpdateInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateInfos: pulumi.decodeOptionalInput(
        map['updateInfos'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceStateInfoUpdateInfo.fromMap),
      ),
    );
  }
}
