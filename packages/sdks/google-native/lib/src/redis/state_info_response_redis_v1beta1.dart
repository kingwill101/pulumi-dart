// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_info_response_redis_v1beta1.dart';

/// Represents additional information about the state of the cluster.
class const StateInfoResponseRedisV1beta1({
  /// Describes ongoing update on the cluster when cluster state is UPDATING.
  required final pulumi.Input<UpdateInfoResponseRedisV1beta1> updateInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateInfo':
          pulumi.Input.mapInputValue<
            UpdateInfoResponseRedisV1beta1,
            Map<String, dynamic>
          >(updateInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateInfo: pulumi.decodeObjectInput(
        map['updateInfo'],
        UpdateInfoResponseRedisV1beta1.fromMap,
      ),
    );
  }
}
