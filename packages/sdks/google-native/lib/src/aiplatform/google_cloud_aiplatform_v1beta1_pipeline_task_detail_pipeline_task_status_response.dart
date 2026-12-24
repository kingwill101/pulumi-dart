// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// A single record of the task status.
class const GoogleCloudAiplatformV1beta1PipelineTaskDetailPipelineTaskStatusResponse({
  /// The error that occurred during the state. May be set when the state is any of the non-final state (PENDING/RUNNING/CANCELLING) or FAILED state. If the state is FAILED, the error here is final and not going to be retried. If the state is a non-final state, the error indicates a system-error being retried.
  required final pulumi.Input<GoogleRpcStatusResponseAiplatformV1beta1> error,

  /// The state of the task.
  required final pulumi.Input<String> state,

  /// Update time of this status.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponseAiplatformV1beta1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
