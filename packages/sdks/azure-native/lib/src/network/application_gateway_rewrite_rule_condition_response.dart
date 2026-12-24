// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set of conditions in the Rewrite Rule in Application Gateway.
class const ApplicationGatewayRewriteRuleConditionResponse({
  /// Setting this parameter to truth value with force the pattern to do a case in-sensitive comparison.
  final pulumi.Input<bool?>? ignoreCase,

  /// Setting this value as truth will force to check the negation of the condition given by the user.
  final pulumi.Input<bool?>? negate,

  /// The pattern, either fixed string or regular expression, that evaluates the truthfulness of the condition.
  final pulumi.Input<String?>? pattern,

  /// The condition parameter of the RewriteRuleCondition.
  final pulumi.Input<String?>? variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreCase': ?ignoreCase,
      'negate': ?negate,
      'pattern': ?pattern,
      'variable': ?variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
      negate: pulumi.decodeOptionalInput(map['negate'], pulumi.decodeBool),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      variable: pulumi.decodeOptionalInput(
        map['variable'],
        pulumi.decodeString,
      ),
    );
  }
}
