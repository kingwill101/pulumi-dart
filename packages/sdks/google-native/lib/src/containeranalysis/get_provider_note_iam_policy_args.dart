// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containeranalysis_v1alpha1_get_provider_note_iam_policy_args_doc}
/// Arguments for getProviderNoteIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1alpha1_get_provider_note_iam_policy_args_doc}
class const GetProviderNoteIamPolicyArgs({
  required final pulumi.Input<String> noteId,
  required final pulumi.Input<String> providerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'noteId': noteId, 'providerId': providerId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noteId: pulumi.decodeInput(map['noteId'], pulumi.decodeString),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
    );
  }
}
