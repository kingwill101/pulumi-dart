import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_filter_rule_response.dart';
import 'firewall_policy_nat_rule_response.dart';

/// Result data returned by getFirewallPolicyRuleGroup.
class const GetFirewallPolicyRuleGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Priority of the Firewall Policy Rule Group resource.
  final int? priority,

  /// The provisioning state of the firewall policy rule group resource.
  final String? provisioningState,

  /// Group of Firewall Policy rules.
  final List<dynamic>? rules,

  /// Rule Group type.
  final String? type,
}) {
  /// Typed view of [rules].
  List<GetFirewallPolicyRuleGroupResultRulesUnion>? get rulesValue =>
      pulumi.decodeOptional<List<GetFirewallPolicyRuleGroupResultRulesUnion>>(
        rules,
        (items) =>
            pulumi.decodeList<GetFirewallPolicyRuleGroupResultRulesUnion>(
              items,
              GetFirewallPolicyRuleGroupResultRulesUnion.fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'provisioningState': ?provisioningState,
      'rules': ?rules,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'ruleType' wire property.
sealed class GetFirewallPolicyRuleGroupResultRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetFirewallPolicyRuleGroupResultRulesUnion item => item,
    FirewallPolicyFilterRuleResponse item =>
      GetFirewallPolicyRuleGroupResultRulesUnionAsFirewallPolicyFilterRuleResponse(
        item,
      ),
    FirewallPolicyNatRuleResponse item =>
      GetFirewallPolicyRuleGroupResultRulesUnionAsFirewallPolicyNatRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetFirewallPolicyRuleGroupResultRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetFirewallPolicyRuleGroupResultRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'FirewallPolicyFilterRule' =>
      GetFirewallPolicyRuleGroupResultRulesUnionAsFirewallPolicyFilterRuleResponse(
        FirewallPolicyFilterRuleResponse.fromMap(map),
      ),
    'FirewallPolicyNatRule' =>
      GetFirewallPolicyRuleGroupResultRulesUnionAsFirewallPolicyNatRuleResponse(
        FirewallPolicyNatRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetFirewallPolicyRuleGroupResultRulesUnion discriminator',
    ),
  };
}

final class const GetFirewallPolicyRuleGroupResultRulesUnionAsFirewallPolicyFilterRuleResponse(
  final FirewallPolicyFilterRuleResponse value,
) extends GetFirewallPolicyRuleGroupResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'FirewallPolicyFilterRule',
    ...value.toMap(),
  };
}

final class const GetFirewallPolicyRuleGroupResultRulesUnionAsFirewallPolicyNatRuleResponse(
  final FirewallPolicyNatRuleResponse value,
) extends GetFirewallPolicyRuleGroupResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'FirewallPolicyNatRule',
    ...value.toMap(),
  };
}
