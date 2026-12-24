// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expr_compute_v1.dart';
import 'security_policy_rule_matcher_config_compute_v1.dart';
import 'security_policy_rule_matcher_versioned_expr_compute_v1.dart';

/// Represents a match condition that incoming traffic is evaluated against. Exactly one field must be specified.
class const SecurityPolicyRuleMatcherComputeV1({
  /// The configuration options available when specifying versioned_expr. This field must be specified if versioned_expr is specified and cannot be specified if versioned_expr is not specified.
  final pulumi.Input<SecurityPolicyRuleMatcherConfigComputeV1?>? config,

  /// User defined CEVAL expression. A CEVAL expression is used to specify match criteria such as origin.ip, source.region_code and contents in the request header. Expressions containing `evaluateThreatIntelligence` require Cloud Armor Managed Protection Plus tier and are not supported in Edge Policies nor in Regional Policies. Expressions containing `evaluatePreconfiguredExpr('sourceiplist-*')` require Cloud Armor Managed Protection Plus tier and are only supported in Global Security Policies.
  final pulumi.Input<ExprComputeV1?>? expr,

  /// Preconfigured versioned expression. If this field is specified, config must also be specified. Available preconfigured expressions along with their requirements are: SRC_IPS_V1 - must specify the corresponding src_ip_range field in config.
  final pulumi.Input<SecurityPolicyRuleMatcherVersionedExprComputeV1?>?
  versionedExpr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyRuleMatcherConfigComputeV1,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'expr':
          ?pulumi.Input.mapOptionalInputValue<
            ExprComputeV1,
            Map<String, dynamic>
          >(expr, (value) => value.toMap()),
      'versionedExpr':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyRuleMatcherVersionedExprComputeV1,
            String
          >(versionedExpr, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        SecurityPolicyRuleMatcherConfigComputeV1.fromMap,
      ),
      expr: pulumi.decodeOptionalObjectInput(
        map['expr'],
        ExprComputeV1.fromMap,
      ),
      versionedExpr: pulumi.decodeEnumOptionalInput(
        map['versionedExpr'],
        SecurityPolicyRuleMatcherVersionedExprComputeV1.fromValue,
      ),
    );
  }
}
