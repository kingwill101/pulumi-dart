// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkebackup_v1_get_restore_plan_restore_volume_restore_iam_policy_args_doc}
/// Arguments for getRestorePlanRestoreVolumeRestoreIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_gkebackup_v1_get_restore_plan_restore_volume_restore_iam_policy_args_doc}
class const GetRestorePlanRestoreVolumeRestoreIamPolicyArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> restoreId,
  required final pulumi.Input<String> restorePlanId,
  required final pulumi.Input<String> volumeRestoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
      'restoreId': restoreId,
      'restorePlanId': restorePlanId,
      'volumeRestoreId': volumeRestoreId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      restoreId: pulumi.decodeInput(map['restoreId'], pulumi.decodeString),
      restorePlanId: pulumi.decodeInput(
        map['restorePlanId'],
        pulumi.decodeString,
      ),
      volumeRestoreId: pulumi.decodeInput(
        map['volumeRestoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
