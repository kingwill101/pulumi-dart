// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_custom_response_body.dart';
import 'rule_group_monetization_config.dart';
import 'rule_group_rule.dart';
import 'rule_group_visibility_config.dart';

/// Input properties used for looking up and filtering RuleGroup resources.
class const RuleGroupState({
  /// ARN of the WAF rule group.
  final pulumi.Input<String?>? arn,

  /// Web ACL capacity units (WCUs) required for this rule group. See [here](https://docs.aws.amazon.com/waf/latest/APIReference/API_CreateRuleGroup.html#API_CreateRuleGroup_RequestSyntax) for general information and [here](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statements-list.html) for capacity specific information.
  final pulumi.Input<int?>? capacity,

  /// Custom response bodies that can be referenced by `customResponse` actions. See Custom Response Body below for details.
  final pulumi.Input<List<RuleGroupCustomResponseBody>?>? customResponseBodies,

  /// Friendly description of the rule group.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? lockToken,

  /// Monetization configuration for the rule group. Required when any rule uses the `monetize` action. See `monetizationConfig` below for details.
  final pulumi.Input<RuleGroupMonetizationConfig?>? monetizationConfig,

  /// Friendly name of the rule group.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule blocks used to identify the web requests that you want to `allow`, `block`, or `count`. See Rules below for details.
  final pulumi.Input<List<RuleGroupRule>?>? rules,

  /// Raw JSON string to allow more than three nested statements. Conflicts with `rule` attribute. This is for advanced use cases where more than 3 levels of nested statements are required. **There is no drift detection at this time**. If you use this attribute instead of `rule`, you will be foregoing drift detection. Additionally, importing an existing rule group into a configuration with `rulesJson` set will result in a one time in-place update as the remote rule configuration is initially written to the `rule` attribute. See the AWS [documentation](https://docs.aws.amazon.com/waf/latest/APIReference/API_CreateRuleGroup.html) for the JSON structure.
  final pulumi.Input<String?>? rulesJson,

  /// Scope of the rule group, either an AWS CloudFront distribution or a regional application. Valid values are `CLOUDFRONT` or `REGIONAL`. To work with CloudFront, you must also specify the region `us-east-1` (N. Virginia) on the AWS provider.
  final pulumi.Input<String?>? scope,

  /// Array of key:value pairs to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Amazon CloudWatch metrics and web request sample collection configuration. See Visibility Configuration below for details.
  final pulumi.Input<RuleGroupVisibilityConfig?>? visibilityConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacity': ?capacity,
      'customResponseBodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupCustomResponseBody>,
            List<Map<String, dynamic>>
          >(
            customResponseBodies,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupCustomResponseBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'lockToken': ?lockToken,
      'monetizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupMonetizationConfig,
            Map<String, dynamic>
          >(monetizationConfig, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<RuleGroupRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rulesJson': ?rulesJson,
      'scope': ?scope,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'visibilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupVisibilityConfig,
            Map<String, dynamic>
          >(visibilityConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      customResponseBodies: pulumi.decodeOptionalInput(
        map['customResponseBodies'],
        (value) =>
            pulumi.decodeObjectList(value, RuleGroupCustomResponseBody.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lockToken: pulumi.decodeOptionalInput(
        map['lockToken'],
        pulumi.decodeString,
      ),
      monetizationConfig: pulumi.decodeOptionalObjectInput(
        map['monetizationConfig'],
        RuleGroupMonetizationConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RuleGroupRule.fromMap),
      ),
      rulesJson: pulumi.decodeOptionalInput(
        map['rulesJson'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      visibilityConfig: pulumi.decodeOptionalObjectInput(
        map['visibilityConfig'],
        RuleGroupVisibilityConfig.fromMap,
      ),
    );
  }
}
