// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAssessment.
class const GetAssessmentResult({
  /// Assessment Id.
  final String? assessmentId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Assessment Type Description.
  final String? description,

  /// Assessment Id
  final String? id,

  /// Assessment Type Locale.
  final String? locale,

  /// Assessment Name
  final String? name,

  /// Assessment Score.
  final int? score,

  /// Assessment State.
  final String? state,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource Type
  final String? type,

  /// Assessment Type Id.
  final String? typeId,

  /// Assessment Type Version.
  final String? typeVersion,

  /// Workload Id.
  final String? workloadId,

  /// Workload Name.
  final String? workloadName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentId': ?assessmentId,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'locale': ?locale,
      'name': ?name,
      'score': ?score,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'typeId': ?typeId,
      'typeVersion': ?typeVersion,
      'workloadId': ?workloadId,
      'workloadName': ?workloadName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentId: pulumi.decodeOptional(
        map['assessmentId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locale: pulumi.decodeOptional(map['locale'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      score: pulumi.decodeOptional(map['score'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeId: pulumi.decodeOptional(map['typeId'], pulumi.decodeString),
      typeVersion: pulumi.decodeOptional(
        map['typeVersion'],
        pulumi.decodeString,
      ),
      workloadId: pulumi.decodeOptional(map['workloadId'], pulumi.decodeString),
      workloadName: pulumi.decodeOptional(
        map['workloadName'],
        pulumi.decodeString,
      ),
    );
  }
}
