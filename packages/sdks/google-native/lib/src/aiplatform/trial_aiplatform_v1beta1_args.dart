// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_trial_aiplatform_v1beta1_args_doc}
/// The set of arguments for Trial.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_trial_aiplatform_v1beta1_args_doc}
class const TrialAiplatformV1beta1Args({
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> studyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'project': ?project,
      'studyId': studyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      studyId: pulumi.decodeInput(map['studyId'], pulumi.decodeString),
    );
  }
}
