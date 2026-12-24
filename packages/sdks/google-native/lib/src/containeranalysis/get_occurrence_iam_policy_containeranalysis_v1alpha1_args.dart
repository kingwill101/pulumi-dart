// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containeranalysis_v1alpha1_get_occurrence_iam_policy_containeranalysis_v1alpha1_args_doc}
/// Arguments for getOccurrenceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1alpha1_get_occurrence_iam_policy_containeranalysis_v1alpha1_args_doc}
class const GetOccurrenceIamPolicyContaineranalysisV1alpha1Args({
  required final pulumi.Input<String> occurrenceId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'occurrenceId': occurrenceId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      occurrenceId: pulumi.decodeInput(
        map['occurrenceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
