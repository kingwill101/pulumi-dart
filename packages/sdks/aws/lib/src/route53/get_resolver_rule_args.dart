// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_resolver_rule_get_resolver_rule_args_doc}
/// Arguments for getResolverRule.
/// {@endtemplate}
/// {@macro pulumi_route53_get_resolver_rule_get_resolver_rule_args_doc}
class const GetResolverRuleArgs({
  /// Domain name the desired resolver rule forwards DNS queries for. Conflicts with `resolverRuleId`.
  final pulumi.Input<String?>? domainName,

  /// Friendly name of the desired resolver rule. Conflicts with `resolverRuleId`.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the outbound resolver endpoint of the desired resolver rule. Conflicts with `resolverRuleId`.
  final pulumi.Input<String?>? resolverEndpointId,

  /// ID of the desired resolver rule. Conflicts with `domainName`, `name`, `resolverEndpointId` and `ruleType`.
  final pulumi.Input<String?>? resolverRuleId,

  /// Rule type of the desired resolver rule. Valid values are `FORWARD`, `SYSTEM` and `RECURSIVE`. Conflicts with `resolverRuleId`.
  final pulumi.Input<String?>? ruleType,

  /// Map of tags assigned to the resolver rule.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'name': ?name,
      'region': ?region,
      'resolverEndpointId': ?resolverEndpointId,
      'resolverRuleId': ?resolverRuleId,
      'ruleType': ?ruleType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolverEndpointId: pulumi.decodeOptionalInput(
        map['resolverEndpointId'],
        pulumi.decodeString,
      ),
      resolverRuleId: pulumi.decodeOptionalInput(
        map['resolverRuleId'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeOptionalInput(
        map['ruleType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
