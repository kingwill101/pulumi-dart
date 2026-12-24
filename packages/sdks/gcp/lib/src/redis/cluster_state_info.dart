// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_state_info_update_info.dart';

class const ClusterStateInfo({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<ClusterStateInfoUpdateInfo?>? updateInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStateInfoUpdateInfo,
            Map<String, dynamic>
          >(updateInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateInfo: pulumi.decodeOptionalObjectInput(
        map['updateInfo'],
        ClusterStateInfoUpdateInfo.fromMap,
      ),
    );
  }
}
