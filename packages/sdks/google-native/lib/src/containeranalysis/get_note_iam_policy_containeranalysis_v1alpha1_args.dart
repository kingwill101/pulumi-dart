// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containeranalysis_v1alpha1_get_note_iam_policy_containeranalysis_v1alpha1_args_doc}
/// Arguments for getNoteIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1alpha1_get_note_iam_policy_containeranalysis_v1alpha1_args_doc}
class const GetNoteIamPolicyContaineranalysisV1alpha1Args({
  required final pulumi.Input<String> noteId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'noteId': noteId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noteId: pulumi.decodeInput(map['noteId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
