// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The retry policy for the user request
class const RetryPolicyResponse({
  /// Retry count for user request
  final pulumi.Input<int?>? retryCount,

  /// Retry window in minutes for user request
  final pulumi.Input<int?>? retryWindowInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retryCount': ?retryCount,
      'retryWindowInMinutes': ?retryWindowInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retryCount: pulumi.decodeOptionalInput(
        map['retryCount'],
        pulumi.decodeInt,
      ),
      retryWindowInMinutes: pulumi.decodeOptionalInput(
        map['retryWindowInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
