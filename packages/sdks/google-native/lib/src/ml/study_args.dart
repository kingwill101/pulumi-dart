// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_study_config.dart';

/// {@template pulumi_ml_v1_study_args_doc}
/// The set of arguments for Study.
/// {@endtemplate}
/// {@macro pulumi_ml_v1_study_args_doc}
class const StudyArgs({
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Configuration of the study.
  required final pulumi.Input<GoogleCloudMlV1StudyConfig> studyConfig,

  /// Required. The ID to use for the study, which will become the final component of the study's resource name.
  required final pulumi.Input<String> studyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'project': ?project,
      'studyConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfig,
            Map<String, dynamic>
          >(studyConfig, (value) => value.toMap()),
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
      studyConfig: pulumi.decodeObjectInput(
        map['studyConfig'],
        GoogleCloudMlV1StudyConfig.fromMap,
      ),
      studyId: pulumi.decodeInput(map['studyId'], pulumi.decodeString),
    );
  }
}
