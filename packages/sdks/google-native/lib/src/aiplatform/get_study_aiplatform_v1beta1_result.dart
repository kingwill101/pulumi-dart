// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_study_spec_response.dart';

/// Result data returned by getStudy.
class const GetStudyAiplatformV1beta1Result({
  /// Time at which the study was created.
  final String? createTime,

  /// Describes the Study, default value is empty string.
  final String? displayName,

  /// A human readable reason why the Study is inactive. This should be empty if a study is ACTIVE or COMPLETED.
  final String? inactiveReason,

  /// The name of a study. The study's globally unique identifier. Format: `projects/{project}/locations/{location}/studies/{study}`
  final String? name,

  /// The detailed state of a Study.
  final String? state,

  /// Configuration of the Study.
  final GoogleCloudAiplatformV1beta1StudySpecResponse? studySpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'inactiveReason': ?inactiveReason,
      'name': ?name,
      'state': ?state,
      'studySpec': ?studySpec?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      inactiveReason: pulumi.decodeOptional(
        map['inactiveReason'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      studySpec: pulumi.decodeNullableObject(
        map['studySpec'],
        GoogleCloudAiplatformV1beta1StudySpecResponse.fromMap,
      ),
    );
  }
}
