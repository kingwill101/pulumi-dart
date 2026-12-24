// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_quicksight_analysis_permission.dart';

/// Result data returned by getQuicksightAnalysis.
class const GetQuicksightAnalysisResult({
  final String? analysisId,
  final String? arn,
  final String? awsAccountId,
  final String? createdTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? lastPublishedTime,
  final String? lastUpdatedTime,
  final String? name,
  final List<GetQuicksightAnalysisPermission>? permissions,
  final String? region,
  final String? status,
  final Map<String, String>? tags,
  final String? themeArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisId': ?analysisId,
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'createdTime': ?createdTime,
      'id': ?id,
      'lastPublishedTime': ?lastPublishedTime,
      'lastUpdatedTime': ?lastUpdatedTime,
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetQuicksightAnalysisPermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'themeArn': ?themeArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisId: pulumi.decodeOptional(map['analysisId'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptional(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastPublishedTime: pulumi.decodeOptional(
        map['lastPublishedTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQuicksightAnalysisPermission.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeArn: pulumi.decodeOptional(map['themeArn'], pulumi.decodeString),
    );
  }
}
