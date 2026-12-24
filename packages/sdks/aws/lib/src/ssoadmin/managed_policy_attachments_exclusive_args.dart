// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_policy_attachments_exclusive_timeouts.dart';

/// {@template pulumi_ssoadmin_managed_policy_attachments_exclusive_managed_policy_attachments_exclusive_args_doc}
/// The set of arguments for ManagedPolicyAttachmentsExclusive.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_managed_policy_attachments_exclusive_managed_policy_attachments_exclusive_args_doc}
class const ManagedPolicyAttachmentsExclusiveArgs({
  /// ARN of the SSO Instance.
  required final pulumi.Input<String> instanceArn,

  /// Set of ARNs of IAM managed policies to attach to the Permission Set.
  required final pulumi.Input<List<String>> managedPolicyArns,

  /// ARN of the Permission Set.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> permissionSetArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<ManagedPolicyAttachmentsExclusiveTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': instanceArn,
      'managedPolicyArns': managedPolicyArns,
      'permissionSetArn': permissionSetArn,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedPolicyAttachmentsExclusiveTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      managedPolicyArns: pulumi.decodeInput(
        map['managedPolicyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissionSetArn: pulumi.decodeInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ManagedPolicyAttachmentsExclusiveTimeouts.fromMap,
      ),
    );
  }
}
