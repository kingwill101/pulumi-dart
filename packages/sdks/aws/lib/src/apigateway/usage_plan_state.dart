// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'usage_plan_api_stage.dart';
import 'usage_plan_quota_settings.dart';
import 'usage_plan_throttle_settings.dart';

/// Input properties used for looking up and filtering UsagePlan resources.
class const UsagePlanState({
  /// Associated API stages of the usage plan. See `apiStages` Block below.
  final pulumi.Input<List<UsagePlanApiStage>?>? apiStages,

  /// ARN of the usage plan.
  final pulumi.Input<String?>? arn,

  /// Description of a usage plan.
  final pulumi.Input<String?>? description,

  /// Name of the usage plan.
  final pulumi.Input<String?>? name,

  /// AWS Marketplace product identifier to associate with the usage plan as a SaaS product on AWS Marketplace.
  final pulumi.Input<String?>? productCode,

  /// Quota settings of the usage plan. See `quotaSettings` Block below.
  final pulumi.Input<UsagePlanQuotaSettings?>? quotaSettings,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Throttling limits of the usage plan. See `throttleSettings` Block below.
  final pulumi.Input<UsagePlanThrottleSettings?>? throttleSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiStages':
          ?pulumi.Input.mapOptionalInputValue<
            List<UsagePlanApiStage>,
            List<Map<String, dynamic>>
          >(
            apiStages,
            (value) =>
                pulumi.Input.encodeList<
                  UsagePlanApiStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'description': ?description,
      'name': ?name,
      'productCode': ?productCode,
      'quotaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UsagePlanQuotaSettings,
            Map<String, dynamic>
          >(quotaSettings, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'throttleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UsagePlanThrottleSettings,
            Map<String, dynamic>
          >(throttleSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiStages: pulumi.decodeOptionalInput(
        map['apiStages'],
        (value) => pulumi.decodeObjectList(value, UsagePlanApiStage.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      productCode: pulumi.decodeOptionalInput(
        map['productCode'],
        pulumi.decodeString,
      ),
      quotaSettings: pulumi.decodeOptionalObjectInput(
        map['quotaSettings'],
        UsagePlanQuotaSettings.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throttleSettings: pulumi.decodeOptionalObjectInput(
        map['throttleSettings'],
        UsagePlanThrottleSettings.fromMap,
      ),
    );
  }
}
