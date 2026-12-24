// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_approver_definition_response.dart';

/// Managed application Jit access policy.
class const ApplicationJitAccessPolicyResponse({
  /// Whether the JIT access is enabled.
  required final pulumi.Input<bool> jitAccessEnabled,

  /// JIT approval mode.
  final pulumi.Input<String?>? jitApprovalMode,

  /// The JIT approvers
  final pulumi.Input<List<JitApproverDefinitionResponse>?>? jitApprovers,

  /// The maximum duration JIT access is granted. This is an ISO8601 time period value.
  final pulumi.Input<String?>? maximumJitAccessDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jitAccessEnabled': jitAccessEnabled,
      'jitApprovalMode': ?jitApprovalMode,
      'jitApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<JitApproverDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            jitApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  JitApproverDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maximumJitAccessDuration': ?maximumJitAccessDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jitAccessEnabled: pulumi.decodeInput(
        map['jitAccessEnabled'],
        pulumi.decodeBool,
      ),
      jitApprovalMode: pulumi.decodeOptionalInput(
        map['jitApprovalMode'],
        pulumi.decodeString,
      ),
      jitApprovers: pulumi.decodeOptionalInput(
        map['jitApprovers'],
        (value) => pulumi.decodeObjectList(
          value,
          JitApproverDefinitionResponse.fromMap,
        ),
      ),
      maximumJitAccessDuration: pulumi.decodeOptionalInput(
        map['maximumJitAccessDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
