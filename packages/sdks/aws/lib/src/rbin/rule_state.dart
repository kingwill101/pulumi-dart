// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_exclude_resource_tag.dart';
import 'rule_lock_configuration.dart';
import 'rule_resource_tag.dart';
import 'rule_retention_period.dart';

/// Input properties used for looking up and filtering Rule resources.
class const RuleState({
  final pulumi.Input<String?>? arn,

  /// Retention rule description.
  final pulumi.Input<String?>? description,

  /// Exclusion tags to use to identify resources that are to be excluded, or ignored, by a Region-level retention rule. See `excludeResourceTags` below.
  final pulumi.Input<List<RuleExcludeResourceTag>?>? excludeResourceTags,

  /// Information about the retention rule lock configuration. See `lockConfiguration` below.
  final pulumi.Input<RuleLockConfiguration?>? lockConfiguration,

  /// (Timestamp) Date and time at which the unlock delay is set to expire. Only returned for retention rules that have been unlocked and that are still within the unlock delay period.
  final pulumi.Input<String?>? lockEndTime,

  /// (Optional) Lock state of the retention rules to list. Only retention rules with the specified lock state are returned. Valid values are `locked`, `pendingUnlock`, `unlocked`.
  final pulumi.Input<String?>? lockState,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource tags to use to identify resources that are to be retained by a tag-level retention rule. See `resourceTags` below.
  final pulumi.Input<List<RuleResourceTag>?>? resourceTags,

  /// Resource type to be retained by the retention rule. Valid values are `EBS_SNAPSHOT` and `EC2_IMAGE`.
  final pulumi.Input<String?>? resourceType,

  /// Information about the retention period for which the retention rule is to retain resources. See `retentionPeriod` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<RuleRetentionPeriod?>? retentionPeriod,

  /// (String) State of the retention rule. Only retention rules that are in the `available` state retain resources. Valid values include `pending` and `available`.
  final pulumi.Input<String?>? status,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'excludeResourceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleExcludeResourceTag>,
            List<Map<String, dynamic>>
          >(
            excludeResourceTags,
            (value) =>
                pulumi.Input.encodeList<
                  RuleExcludeResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lockConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RuleLockConfiguration,
            Map<String, dynamic>
          >(lockConfiguration, (value) => value.toMap()),
      'lockEndTime': ?lockEndTime,
      'lockState': ?lockState,
      'region': ?region,
      'resourceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleResourceTag>,
            List<Map<String, dynamic>>
          >(
            resourceTags,
            (value) =>
                pulumi.Input.encodeList<RuleResourceTag, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceType': ?resourceType,
      'retentionPeriod':
          ?pulumi.Input.mapOptionalInputValue<
            RuleRetentionPeriod,
            Map<String, dynamic>
          >(retentionPeriod, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludeResourceTags: pulumi.decodeOptionalInput(
        map['excludeResourceTags'],
        (value) =>
            pulumi.decodeObjectList(value, RuleExcludeResourceTag.fromMap),
      ),
      lockConfiguration: pulumi.decodeOptionalObjectInput(
        map['lockConfiguration'],
        RuleLockConfiguration.fromMap,
      ),
      lockEndTime: pulumi.decodeOptionalInput(
        map['lockEndTime'],
        pulumi.decodeString,
      ),
      lockState: pulumi.decodeOptionalInput(
        map['lockState'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeObjectList(value, RuleResourceTag.fromMap),
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      retentionPeriod: pulumi.decodeOptionalObjectInput(
        map['retentionPeriod'],
        RuleRetentionPeriod.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
