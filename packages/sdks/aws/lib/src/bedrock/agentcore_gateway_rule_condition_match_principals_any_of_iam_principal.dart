// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayRuleConditionMatchPrincipalsAnyOfIamPrincipal({
  /// IAM principal ARN. Wildcards are allowed with the `StringLike` operator.
  required final pulumi.Input<String> arn,

  /// Match operator, one of `StringEquals` or `StringLike`. Defaults to `StringEquals`.
  final pulumi.Input<String?>? operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'operator': ?operator};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
    );
  }
}
