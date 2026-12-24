// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resolver_rule_target_ip.dart';

/// Input properties used for looking up and filtering ResolverRule resources.
class const ResolverRuleState({
  /// ARN for the resolver rule.
  final pulumi.Input<String?>? arn,

  /// DNS queries for this domain name are forwarded to the IP addresses that are specified using `targetIp`.
  final pulumi.Input<String?>? domainName,

  /// Friendly name that lets you easily find a rule in the Resolver dashboard in the Route 53 console.
  final pulumi.Input<String?>? name,

  /// When a rule is shared with another AWS account, the account ID of the account that the rule is shared with.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the outbound resolver endpoint that you want to use to route DNS queries to the IP addresses that you specify using `targetIp`.
  /// This argument should only be specified for `FORWARD` type rules.
  final pulumi.Input<String?>? resolverEndpointId,

  /// Rule type. Valid values are `FORWARD`, `SYSTEM` and `RECURSIVE`.
  final pulumi.Input<String?>? ruleType,

  /// Whether the rules is shared and, if so, whether the current account is sharing the rule with another account, or another account is sharing the rule with the current account.
  /// Values are `NOT_SHARED`, `SHARED_BY_ME` or `SHARED_WITH_ME`
  final pulumi.Input<String?>? shareStatus,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block(s) indicating the IPs that you want Resolver to forward DNS queries to (documented below).
  /// This argument should only be specified for `FORWARD` type rules.
  final pulumi.Input<List<ResolverRuleTargetIp>?>? targetIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainName': ?domainName,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'resolverEndpointId': ?resolverEndpointId,
      'ruleType': ?ruleType,
      'shareStatus': ?shareStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResolverRuleTargetIp>,
            List<Map<String, dynamic>>
          >(
            targetIps,
            (value) =>
                pulumi.Input.encodeList<
                  ResolverRuleTargetIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolverEndpointId: pulumi.decodeOptionalInput(
        map['resolverEndpointId'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeOptionalInput(
        map['ruleType'],
        pulumi.decodeString,
      ),
      shareStatus: pulumi.decodeOptionalInput(
        map['shareStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetIps: pulumi.decodeOptionalInput(
        map['targetIps'],
        (value) => pulumi.decodeObjectList(value, ResolverRuleTargetIp.fromMap),
      ),
    );
  }
}
