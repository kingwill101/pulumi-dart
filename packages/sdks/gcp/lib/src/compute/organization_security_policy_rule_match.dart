// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_security_policy_rule_match_config.dart';
import 'organization_security_policy_rule_match_expr.dart';

class const OrganizationSecurityPolicyRuleMatch({
  /// The configuration options for matching the rule.
  /// Structure is documented below.
  final pulumi.Input<OrganizationSecurityPolicyRuleMatchConfig?>? config,

  /// A description of the rule.
  final pulumi.Input<String?>? description,

  /// User defined CEVAL expression. A CEVAL expression is used to specify match criteria such as origin.ip, source.region_code and contents in the request header.
  /// Structure is documented below.
  final pulumi.Input<OrganizationSecurityPolicyRuleMatchExpr?>? expr,

  /// Preconfigured versioned expression. For organization security policy rules,
  /// the only supported type is "SRC_IPS_V1".
  /// **NOTE** : 'FIREWALL' type is deprecated. Please use 'google_compute_firewall_policy_rule' resource instead.
  final pulumi.Input<String?>? versionedExpr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationSecurityPolicyRuleMatchConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'description': ?description,
      'expr':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationSecurityPolicyRuleMatchExpr,
            Map<String, dynamic>
          >(expr, (value) => value.toMap()),
      'versionedExpr': ?versionedExpr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        OrganizationSecurityPolicyRuleMatchConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expr: pulumi.decodeOptionalObjectInput(
        map['expr'],
        OrganizationSecurityPolicyRuleMatchExpr.fromMap,
      ),
      versionedExpr: pulumi.decodeOptionalInput(
        map['versionedExpr'],
        pulumi.decodeString,
      ),
    );
  }
}
