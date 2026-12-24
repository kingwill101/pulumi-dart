// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_study_config_response.dart';

/// Result data returned by getStudy.
class const GetStudyResult({
  /// Time at which the study was created.
  final String? createTime,

  /// A human readable reason why the Study is inactive. This should be empty if a study is ACTIVE or COMPLETED.
  final String? inactiveReason,

  /// The name of a study.
  final String? name,

  /// The detailed state of a study.
  final String? state,

  /// Configuration of the study.
  final GoogleCloudMlV1StudyConfigResponse? studyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'inactiveReason': ?inactiveReason,
      'name': ?name,
      'state': ?state,
      'studyConfig': ?studyConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      inactiveReason: pulumi.decodeOptional(
        map['inactiveReason'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      studyConfig: pulumi.decodeNullableObject(
        map['studyConfig'],
        GoogleCloudMlV1StudyConfigResponse.fromMap,
      ),
    );
  }
}
