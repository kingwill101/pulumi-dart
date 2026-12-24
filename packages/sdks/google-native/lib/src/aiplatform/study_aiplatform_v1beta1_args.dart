// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_study_spec.dart';

/// {@template pulumi_aiplatform_v1beta1_study_aiplatform_v1beta1_args_doc}
/// The set of arguments for Study.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_study_aiplatform_v1beta1_args_doc}
class const StudyAiplatformV1beta1Args({
  /// Describes the Study, default value is empty string.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Configuration of the Study.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1StudySpec> studySpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'location': ?location,
      'project': ?project,
      'studySpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpec,
            Map<String, dynamic>
          >(studySpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      studySpec: pulumi.decodeObjectInput(
        map['studySpec'],
        GoogleCloudAiplatformV1beta1StudySpec.fromMap,
      ),
    );
  }
}
