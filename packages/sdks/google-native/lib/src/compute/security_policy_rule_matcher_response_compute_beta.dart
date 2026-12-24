// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expr_response_compute_beta.dart';
import 'security_policy_rule_matcher_config_response_compute_beta.dart';
import 'security_policy_rule_matcher_expr_options_response_compute_beta.dart';

/// Represents a match condition that incoming traffic is evaluated against. Exactly one field must be specified.
class const SecurityPolicyRuleMatcherResponseComputeBeta({
  /// The configuration options available when specifying versioned_expr. This field must be specified if versioned_expr is specified and cannot be specified if versioned_expr is not specified.
  required final pulumi.Input<
    SecurityPolicyRuleMatcherConfigResponseComputeBeta
  >
  config,

  /// User defined CEVAL expression. A CEVAL expression is used to specify match criteria such as origin.ip, source.region_code and contents in the request header. Expressions containing `evaluateThreatIntelligence` require Cloud Armor Managed Protection Plus tier and are not supported in Edge Policies nor in Regional Policies. Expressions containing `evaluatePreconfiguredExpr('sourceiplist-*')` require Cloud Armor Managed Protection Plus tier and are only supported in Global Security Policies.
  required final pulumi.Input<ExprResponseComputeBeta> expr,

  /// The configuration options available when specifying a user defined CEVAL expression (i.e., 'expr').
  required final pulumi.Input<
    SecurityPolicyRuleMatcherExprOptionsResponseComputeBeta
  >
  exprOptions,

  /// Preconfigured versioned expression. If this field is specified, config must also be specified. Available preconfigured expressions along with their requirements are: SRC_IPS_V1 - must specify the corresponding src_ip_range field in config.
  required final pulumi.Input<String> versionedExpr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleMatcherConfigResponseComputeBeta,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'expr':
          pulumi.Input.mapInputValue<
            ExprResponseComputeBeta,
            Map<String, dynamic>
          >(expr, (value) => value.toMap()),
      'exprOptions':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleMatcherExprOptionsResponseComputeBeta,
            Map<String, dynamic>
          >(exprOptions, (value) => value.toMap()),
      'versionedExpr': versionedExpr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        SecurityPolicyRuleMatcherConfigResponseComputeBeta.fromMap,
      ),
      expr: pulumi.decodeObjectInput(
        map['expr'],
        ExprResponseComputeBeta.fromMap,
      ),
      exprOptions: pulumi.decodeObjectInput(
        map['exprOptions'],
        SecurityPolicyRuleMatcherExprOptionsResponseComputeBeta.fromMap,
      ),
      versionedExpr: pulumi.decodeInput(
        map['versionedExpr'],
        pulumi.decodeString,
      ),
    );
  }
}
