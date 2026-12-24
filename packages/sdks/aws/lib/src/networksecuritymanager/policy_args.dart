// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_configuration.dart';
import 'policy_template_or_rule.dart';

/// {@template pulumi_networksecuritymanager_policy_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_networksecuritymanager_policy_policy_args_doc}
class const PolicyArgs({
  /// Settings that control the policy's behavior. See `configuration` below.
  required final pulumi.Input<PolicyConfiguration> configuration,

  /// Description of the policy.
  final pulumi.Input<String?>? description,

  /// Firewall type of the policy. Valid values: `WAF`, `SHIELD_ADVANCED`, `IGW_FIREWALL`. Changing this value forces a new resource.
  required final pulumi.Input<String> firewallType,

  /// Whether to publish the policy. When `true`, the policy is saved in the published (`ACTIVE`) state. When `false`, it is saved as a draft (`DRAFT`); for a published policy, the draft is saved on top of the published version. Defaults to `true`.
  final pulumi.Input<bool?>? isPublished,

  /// Name of the policy. Changing this value forces a new resource.
  final pulumi.Input<String?>? name,

  /// Priority of the policy. A lower number indicates a higher priority. Minimum value of `1`. Must be unique across policies in the AWS account.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Ordered list of templates and rules to associate with the policy. For `WAF` policies, specify 1 to 100 entries, of which at most 2 can be templates. `IGW_FIREWALL` policies require at least 1 entry. Must be omitted for `SHIELD_ADVANCED` policies. See `templateOrRule` below.
  ///
  /// &gt; **Note:** A rule or template referenced by a published policy cannot be deleted. Configure `createBeforeDestroy` on referenced rule and template resources so that a replacement is associated with the policy before the old resource is deleted.
  final pulumi.Input<List<PolicyTemplateOrRule>?>? templateOrRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<PolicyConfiguration, Map<String, dynamic>>(
            configuration,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'firewallType': firewallType,
      'isPublished': ?isPublished,
      'name': ?name,
      'priority': priority,
      'region': ?region,
      'tags': ?tags,
      'templateOrRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyTemplateOrRule>,
            List<Map<String, dynamic>>
          >(
            templateOrRules,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyTemplateOrRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        PolicyConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firewallType: pulumi.decodeInput(
        map['firewallType'],
        pulumi.decodeString,
      ),
      isPublished: pulumi.decodeOptionalInput(
        map['isPublished'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateOrRules: pulumi.decodeOptionalInput(
        map['templateOrRules'],
        (value) => pulumi.decodeObjectList(value, PolicyTemplateOrRule.fromMap),
      ),
    );
  }
}
