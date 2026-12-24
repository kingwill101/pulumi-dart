// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HttpRouteRuleActionRetryPolicy({
  /// Specifies the allowed number of retries.
  final pulumi.Input<int?>? numRetries,

  /// Specifies a non-zero timeout per retry attempt. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? perTryTimeout,

  /// Specifies one or more conditions when this retry policy applies.
  final pulumi.Input<List<String>?>? retryConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numRetries': ?numRetries,
      'perTryTimeout': ?perTryTimeout,
      'retryConditions': ?retryConditions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numRetries: pulumi.decodeOptionalInput(
        map['numRetries'],
        pulumi.decodeInt,
      ),
      perTryTimeout: pulumi.decodeOptionalInput(
        map['perTryTimeout'],
        pulumi.decodeString,
      ),
      retryConditions: pulumi.decodeOptionalInput(
        map['retryConditions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
