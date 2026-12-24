// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesDomainVerificationData({
  final pulumi.Input<String?>? errorMessage,

  /// Available values: "pending", "active", "deactivated", "blocked", "error".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errorMessage': ?errorMessage, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
