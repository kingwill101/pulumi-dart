// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_plan_rule.dart';
import 'get_plan_scan_setting.dart';

/// Result data returned by getPlan.
class const GetPlanResult({
  /// ARN of the backup plan.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Display name of a backup plan.
  final String? name,
  final String? planId,
  final String? region,

  /// Rules of a backup plan. See below.
  final List<GetPlanRule>? rules,

  /// Scanning configuration for the backup rule. See below.
  final List<GetPlanScanSetting>? scanSettings,

  /// Metadata that you can assign to help organize the plans you create.
  final Map<String, String>? tags,

  /// Unique, randomly generated, Unicode, UTF-8 encoded string that serves as the version ID of the backup plan.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'planId': ?planId,
      'region': ?region,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPlanRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'scanSettings': ?switch (scanSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPlanScanSetting, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      planId: pulumi.decodeOptional(map['planId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetPlanRule.fromMap),
      ),
      scanSettings: pulumi.decodeOptional(
        map['scanSettings'],
        (value) => pulumi.decodeObjectList(value, GetPlanScanSetting.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
