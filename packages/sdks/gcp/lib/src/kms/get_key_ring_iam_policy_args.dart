// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_key_ring_iam_policy_get_key_ring_iam_policy_args_doc}
/// Arguments for getKeyRingIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_kms_get_key_ring_iam_policy_get_key_ring_iam_policy_args_doc}
class const GetKeyRingIamPolicyArgs({
  /// The key ring ID, in the form
  /// `{project_id}/{location_name}/{key_ring_name}` or
  /// `{location_name}/{key_ring_name}`. In the second form, the provider's
  /// project setting will be used as a fallback.
  required final pulumi.Input<String> keyRingId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyRingId': keyRingId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyRingId: pulumi.decodeInput(map['keyRingId'], pulumi.decodeString),
    );
  }
}
