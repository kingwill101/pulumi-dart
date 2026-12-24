// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_rewrite_rule_set_rewrite_rule.dart';

class const GetApplicationGatewayRewriteRuleSet({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// One or more `rewriteRule` blocks as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayRewriteRuleSetRewriteRule>
  >
  rewriteRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'rewriteRules':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayRewriteRuleSetRewriteRule>,
            List<Map<String, dynamic>>
          >(
            rewriteRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayRewriteRuleSetRewriteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rewriteRules: pulumi.decodeInput(
        map['rewriteRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRewriteRuleSetRewriteRule.fromMap,
        ),
      ),
    );
  }
}
