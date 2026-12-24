// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_rewrite_rule.dart';

/// Rewrite rule set of an application gateway.
class const ApplicationGatewayRewriteRuleSet({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the rewrite rule set that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Rewrite rules in the rewrite rule set.
  final pulumi.Input<List<ApplicationGatewayRewriteRule>?>? rewriteRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'rewriteRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRule>,
            List<Map<String, dynamic>>
          >(
            rewriteRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rewriteRules: pulumi.decodeOptionalInput(
        map['rewriteRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRule.fromMap,
        ),
      ),
    );
  }
}
