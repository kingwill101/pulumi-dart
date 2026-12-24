// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Table Access Policy Properties Object.
class const TableAccessPolicyResponse({
  /// Expiry time of the access policy
  final pulumi.Input<String?>? expiryTime,

  /// Required. List of abbreviated permissions. Supported permission values include 'r','a','u','d'
  required final pulumi.Input<String> permission,

  /// Start time of the access policy
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiryTime': ?expiryTime,
      'permission': permission,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
