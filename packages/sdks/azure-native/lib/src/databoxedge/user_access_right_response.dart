// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The mapping between a particular user and the access type on the SMB share.
class const UserAccessRightResponse({
  /// Type of access to be allowed for the user.
  required final pulumi.Input<String> accessType,

  /// User ID (already existing in the device).
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessType': accessType, 'userId': userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeInput(map['accessType'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
