// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataQualitySpecRuleTableConditionExpectation({
  /// The SQL expression.
  required final pulumi.Input<String> sqlExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sqlExpression': sqlExpression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sqlExpression: pulumi.decodeInput(
        map['sqlExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
