// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_encryption_configuration.dart';
import 'rule_group_rule_group.dart';

/// Input properties used for looking up and filtering RuleGroup resources.
class const RuleGroupState({
  /// ARN that identifies the rule group.
  final pulumi.Input<String?>? arn,

  /// Maximum number of operating resources that this rule group can use. For a stateless rule group, the capacity required is the sum of the capacity requirements of the individual rules. For a stateful rule group, the minimum capacity required is the number of individual rules.
  final pulumi.Input<int?>? capacity,

  /// Friendly description of the rule group.
  final pulumi.Input<String?>? description,

  /// KMS encryption configuration settings. See `encryptionConfiguration` below for details.
  final pulumi.Input<RuleGroupEncryptionConfiguration?>?
  encryptionConfiguration,

  /// Friendly name of the rule group.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block that defines the rule group rules. Required unless `rules` is specified. See `ruleGroup` below for details.
  final pulumi.Input<RuleGroupRuleGroup?>? ruleGroup,

  /// Stateful rule group rules specifications in Suricata file format, with one rule per line. Use this to import your existing Suricata compatible rule groups. Required unless `ruleGroup` is specified.
  final pulumi.Input<String?>? rules,

  /// Map of key:value pairs to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether the rule group is stateless (containing stateless rules) or stateful (containing stateful rules). Valid values include: `STATEFUL` or `STATELESS`.
  final pulumi.Input<String?>? type,

  /// String token used when updating the rule group.
  final pulumi.Input<String?>? updateToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacity': ?capacity,
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'ruleGroup':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleGroup,
            Map<String, dynamic>
          >(ruleGroup, (value) => value.toMap()),
      'rules': ?rules,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'updateToken': ?updateToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        RuleGroupEncryptionConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleGroup: pulumi.decodeOptionalObjectInput(
        map['ruleGroup'],
        RuleGroupRuleGroup.fromMap,
      ),
      rules: pulumi.decodeOptionalInput(map['rules'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateToken: pulumi.decodeOptionalInput(
        map['updateToken'],
        pulumi.decodeString,
      ),
    );
  }
}
