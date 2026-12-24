// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_advanced_backup_setting.dart';
import 'plan_rule.dart';
import 'plan_scan_setting.dart';

/// Input properties used for looking up and filtering Plan resources.
class const PlanState({
  /// Object that specifies backup options for each resource type. Detailed below.
  final pulumi.Input<List<PlanAdvancedBackupSetting>?>? advancedBackupSettings,

  /// ARN of the backup plan.
  final pulumi.Input<String?>? arn,

  /// Display name of a backup plan.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule that specifies a scheduled task used to back up a selection of resources. Detailed below.
  final pulumi.Input<List<PlanRule>?>? rules,

  /// Block for scanning configuration for the backup rule and includes the malware scanner, and scan mode of either full or incremental. Detailed below.
  final pulumi.Input<List<PlanScanSetting>?>? scanSettings,

  /// Metadata that you can assign to help organize the plans you create. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Unique, randomly generated, Unicode, UTF-8 encoded string that serves as the version ID of the backup plan.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedBackupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanAdvancedBackupSetting>,
            List<Map<String, dynamic>>
          >(
            advancedBackupSettings,
            (value) =>
                pulumi.Input.encodeList<
                  PlanAdvancedBackupSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'name': ?name,
      'region': ?region,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) => pulumi.Input.encodeList<PlanRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'scanSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanScanSetting>,
            List<Map<String, dynamic>>
          >(
            scanSettings,
            (value) =>
                pulumi.Input.encodeList<PlanScanSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedBackupSettings: pulumi.decodeOptionalInput(
        map['advancedBackupSettings'],
        (value) =>
            pulumi.decodeObjectList(value, PlanAdvancedBackupSetting.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, PlanRule.fromMap),
      ),
      scanSettings: pulumi.decodeOptionalInput(
        map['scanSettings'],
        (value) => pulumi.decodeObjectList(value, PlanScanSetting.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
