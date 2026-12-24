// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayRewriteRuleSetRewriteRuleCondition({
  /// Perform a case in-sensitive comparison. Defaults to `false`
  final pulumi.Input<bool?>? ignoreCase,

  /// Negate the result of the condition evaluation. Defaults to `false`
  final pulumi.Input<bool?>? negate,

  /// The pattern, either fixed string or regular expression, that evaluates the truthfulness of the condition.
  required final pulumi.Input<String> pattern,

  /// The [variable](https://docs.microsoft.com/azure/application-gateway/rewrite-http-headers#server-variables) of the condition.
  required final pulumi.Input<String> variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreCase': ?ignoreCase,
      'negate': ?negate,
      'pattern': pattern,
      'variable': variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
      negate: pulumi.decodeOptionalInput(map['negate'], pulumi.decodeBool),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      variable: pulumi.decodeInput(map['variable'], pulumi.decodeString),
    );
  }
}
