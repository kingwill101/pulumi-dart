// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_rule_match_config.dart';
import 'get_security_policy_rule_match_expr.dart';
import 'get_security_policy_rule_match_expr_option.dart';

class const GetSecurityPolicyRuleMatch({
  /// The configuration options available when specifying versioned_expr. This field must be specified if versionedExpr is specified and cannot be specified if versionedExpr is not specified.
  required final pulumi.Input<List<GetSecurityPolicyRuleMatchConfig>> configs,

  /// The configuration options available when specifying a user defined CEVAL expression (i.e., 'expr').
  required final pulumi.Input<List<GetSecurityPolicyRuleMatchExprOption>>
  exprOptions,

  /// User defined CEVAL expression. A CEVAL expression is used to specify match criteria such as origin.ip, source.region_code and contents in the request header.
  required final pulumi.Input<List<GetSecurityPolicyRuleMatchExpr>> exprs,

  /// Predefined rule expression. If this field is specified, config must also be specified. Available options:   SRC_IPS_V1: Must specify the corresponding srcIpRanges field in config.
  required final pulumi.Input<String> versionedExpr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleMatchConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleMatchConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exprOptions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleMatchExprOption>,
            List<Map<String, dynamic>>
          >(
            exprOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleMatchExprOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exprs':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleMatchExpr>,
            List<Map<String, dynamic>>
          >(
            exprs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleMatchExpr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'versionedExpr': versionedExpr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeInput(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleMatchConfig.fromMap,
        ),
      ),
      exprOptions: pulumi.decodeInput(
        map['exprOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleMatchExprOption.fromMap,
        ),
      ),
      exprs: pulumi.decodeInput(
        map['exprs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleMatchExpr.fromMap,
        ),
      ),
      versionedExpr: pulumi.decodeInput(
        map['versionedExpr'],
        pulumi.decodeString,
      ),
    );
  }
}
