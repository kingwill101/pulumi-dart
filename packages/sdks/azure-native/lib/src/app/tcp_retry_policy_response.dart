// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy that defines tcp request retry conditions
class const TcpRetryPolicyResponse({
  /// Maximum number of attempts to connect to the tcp service
  final pulumi.Input<int?>? maxConnectAttempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxConnectAttempts': ?maxConnectAttempts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConnectAttempts: pulumi.decodeOptionalInput(
        map['maxConnectAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
