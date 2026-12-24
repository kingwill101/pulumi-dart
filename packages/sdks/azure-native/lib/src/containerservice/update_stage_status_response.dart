// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_group_status_response.dart';
import 'update_status_response.dart';
import 'wait_status_response.dart';

/// The status of a UpdateStage.
class const UpdateStageStatusResponse({
  /// The status of the wait period configured on the UpdateStage.
  required final pulumi.Input<WaitStatusResponse> afterStageWaitStatus,

  /// The list of groups to be updated as part of this UpdateStage.
  required final pulumi.Input<List<UpdateGroupStatusResponse>> groups,

  /// The name of the UpdateStage.
  required final pulumi.Input<String> name,

  /// The status of the UpdateStage.
  required final pulumi.Input<UpdateStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterStageWaitStatus':
          pulumi.Input.mapInputValue<WaitStatusResponse, Map<String, dynamic>>(
            afterStageWaitStatus,
            (value) => value.toMap(),
          ),
      'groups':
          pulumi.Input.mapInputValue<
            List<UpdateGroupStatusResponse>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  UpdateGroupStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'status':
          pulumi.Input.mapInputValue<
            UpdateStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterStageWaitStatus: pulumi.decodeObjectInput(
        map['afterStageWaitStatus'],
        WaitStatusResponse.fromMap,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) =>
            pulumi.decodeObjectList(value, UpdateGroupStatusResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(
        map['status'],
        UpdateStatusResponse.fromMap,
      ),
    );
  }
}
