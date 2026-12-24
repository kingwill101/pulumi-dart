// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Evaluates whether the provided expression is true.The SQL expression needs to use BigQuery standard SQL syntax and should produce a scalar boolean result.Example: MIN(col1) &gt;= 0
class const GoogleCloudDataplexV1DataQualityRuleTableConditionExpectationResponse({
  /// Optional. The SQL expression.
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
