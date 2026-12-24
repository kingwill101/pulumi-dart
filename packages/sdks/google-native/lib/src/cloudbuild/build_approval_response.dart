// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_config_response.dart';
import 'approval_result_response.dart';

/// BuildApproval describes a build's approval configuration, state, and result.
class const BuildApprovalResponse({
  /// Configuration for manual approval of this build.
  required final pulumi.Input<ApprovalConfigResponse> config,

  /// Result of manual approval for this Build.
  required final pulumi.Input<ApprovalResultResponse> result,

  /// The state of this build's approval.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            ApprovalConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'result':
          pulumi.Input.mapInputValue<
            ApprovalResultResponse,
            Map<String, dynamic>
          >(result, (value) => value.toMap()),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        ApprovalConfigResponse.fromMap,
      ),
      result: pulumi.decodeObjectInput(
        map['result'],
        ApprovalResultResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
