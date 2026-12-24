// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_rewrite_rule_set_rewrite_rule.dart';

class const ApplicationGatewayRewriteRuleSet({
  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// Unique name of the rewrite rule set block
  required final pulumi.Input<String> name,

  /// One or more `rewriteRule` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleSetRewriteRule>?>?
  rewriteRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': name,
      'rewriteRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleSetRewriteRule>,
            List<Map<String, dynamic>>
          >(
            rewriteRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleSetRewriteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rewriteRules: pulumi.decodeOptionalInput(
        map['rewriteRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSetRewriteRule.fromMap,
        ),
      ),
    );
  }
}
