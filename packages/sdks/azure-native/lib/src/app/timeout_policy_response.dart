// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy to set request timeouts
class const TimeoutPolicyResponse({
  /// Timeout, in seconds, for a request to initiate a connection
  final pulumi.Input<int?>? connectionTimeoutInSeconds,

  /// Timeout, in seconds, for a request to respond
  final pulumi.Input<int?>? responseTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionTimeoutInSeconds': ?connectionTimeoutInSeconds,
      'responseTimeoutInSeconds': ?responseTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['connectionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      responseTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['responseTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
