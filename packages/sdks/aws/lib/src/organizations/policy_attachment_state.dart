// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PolicyAttachment resources.
class const PolicyAttachmentState({
  /// Unique identifier (ID) of the policy that you want to attach to the target.
  final pulumi.Input<String?>? policyId,

  /// If set to `true`, destroy will **not** detach the policy and instead just remove the resource from state. This can be useful in situations where the attachment must be preserved to meet the AWS minimum requirement of 1 attached policy.
  final pulumi.Input<bool?>? skipDestroy,

  /// Unique identifier (ID) of the root, organizational unit, or account number that you want to attach the policy to.
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': ?policyId,
      'skipDestroy': ?skipDestroy,
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
