// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_approver_definition.dart';

/// Managed application Jit access policy.
class const ApplicationJitAccessPolicy({
  /// Whether the JIT access is enabled.
  required final pulumi.Input<bool> jitAccessEnabled,

  /// JIT approval mode.
  final pulumi.Input<dynamic>? jitApprovalMode,

  /// The JIT approvers
  final pulumi.Input<List<JitApproverDefinition>?>? jitApprovers,

  /// The maximum duration JIT access is granted. This is an ISO8601 time period value.
  final pulumi.Input<String?>? maximumJitAccessDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jitAccessEnabled': jitAccessEnabled,
      'jitApprovalMode': ?jitApprovalMode,
      'jitApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<JitApproverDefinition>,
            List<Map<String, dynamic>>
          >(
            jitApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  JitApproverDefinition,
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
        (value) => value,
      ),
      jitApprovers: pulumi.decodeOptionalInput(
        map['jitApprovers'],
        (value) =>
            pulumi.decodeObjectList(value, JitApproverDefinition.fromMap),
      ),
      maximumJitAccessDuration: pulumi.decodeOptionalInput(
        map['maximumJitAccessDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
