// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GrpcRouteRuleActionRetryPolicy({
  /// Specifies the allowed number of retries.
  final pulumi.Input<int?>? numRetries,

  /// Specifies one or more conditions when this retry policy applies.
  /// Each value may be one of: `connect-failure`, `refused-stream`, `cancelled`, `deadline-exceeded`, `resource-exhausted`, `unavailable`.
  final pulumi.Input<List<String>?>? retryConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numRetries': ?numRetries,
      'retryConditions': ?retryConditions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numRetries: pulumi.decodeOptionalInput(
        map['numRetries'],
        pulumi.decodeInt,
      ),
      retryConditions: pulumi.decodeOptionalInput(
        map['retryConditions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
