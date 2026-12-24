// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_filter_response.dart';
import 'resource_status_response.dart';

/// Result data returned by getEvaluation.
class const GetEvaluationResult({
  /// [Output only] Create time stamp
  final String? createTime,

  /// The Cloud Storage bucket name for custom rules.
  final String? customRulesBucket,

  /// Description of the Evaluation
  final String? description,

  /// Labels as key value pairs
  final Map<String, String>? labels,

  /// name of resource names have the form 'projects/{project_id}/locations/{location_id}/evaluations/{evaluation_id}'
  final String? name,

  /// annotations as key value pairs
  final ResourceFilterResponse? resourceFilter,

  /// [Output only] The updated rule ids if exist.
  final ResourceStatusResponse? resourceStatus,

  /// the name of the rule
  final List<String>? ruleNames,

  /// [Output only] The updated rule ids if exist.
  final List<String>? ruleVersions,

  /// crontab format schedule for scheduled evaluation, currently only support the following schedule: "0 */1 * * *", "0 */6 * * *", "0 */12 * * *", "0 0 */1 * *", "0 0 */7 * *",
  final String? schedule,

  /// [Output only] Update time stamp
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'customRulesBucket': ?customRulesBucket,
      'description': ?description,
      'labels': ?labels,
      'name': ?name,
      'resourceFilter': ?resourceFilter?.toMap(),
      'resourceStatus': ?resourceStatus?.toMap(),
      'ruleNames': ?ruleNames,
      'ruleVersions': ?ruleVersions,
      'schedule': ?schedule,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customRulesBucket: pulumi.decodeOptional(
        map['customRulesBucket'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceFilter: pulumi.decodeNullableObject(
        map['resourceFilter'],
        ResourceFilterResponse.fromMap,
      ),
      resourceStatus: pulumi.decodeNullableObject(
        map['resourceStatus'],
        ResourceStatusResponse.fromMap,
      ),
      ruleNames: pulumi.decodeOptional(
        map['ruleNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ruleVersions: pulumi.decodeOptional(
        map['ruleVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schedule: pulumi.decodeOptional(map['schedule'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
