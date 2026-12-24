// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expr_response_compute_v1.dart';
import 'security_policy_rule_matcher_config_response_compute_v1.dart';

/// Represents a match condition that incoming traffic is evaluated against. Exactly one field must be specified.
class const SecurityPolicyRuleMatcherResponseComputeV1({
  /// The configuration options available when specifying versioned_expr. This field must be specified if versioned_expr is specified and cannot be specified if versioned_expr is not specified.
  required final pulumi.Input<SecurityPolicyRuleMatcherConfigResponseComputeV1>
  config,

  /// User defined CEVAL expression. A CEVAL expression is used to specify match criteria such as origin.ip, source.region_code and contents in the request header. Expressions containing `evaluateThreatIntelligence` require Cloud Armor Managed Protection Plus tier and are not supported in Edge Policies nor in Regional Policies. Expressions containing `evaluatePreconfiguredExpr('sourceiplist-*')` require Cloud Armor Managed Protection Plus tier and are only supported in Global Security Policies.
  required final pulumi.Input<ExprResponseComputeV1> expr,

  /// Preconfigured versioned expression. If this field is specified, config must also be specified. Available preconfigured expressions along with their requirements are: SRC_IPS_V1 - must specify the corresponding src_ip_range field in config.
  required final pulumi.Input<String> versionedExpr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleMatcherConfigResponseComputeV1,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'expr':
          pulumi.Input.mapInputValue<
            ExprResponseComputeV1,
            Map<String, dynamic>
          >(expr, (value) => value.toMap()),
      'versionedExpr': versionedExpr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        SecurityPolicyRuleMatcherConfigResponseComputeV1.fromMap,
      ),
      expr: pulumi.decodeObjectInput(
        map['expr'],
        ExprResponseComputeV1.fromMap,
      ),
      versionedExpr: pulumi.decodeInput(
        map['versionedExpr'],
        pulumi.decodeString,
      ),
    );
  }
}
