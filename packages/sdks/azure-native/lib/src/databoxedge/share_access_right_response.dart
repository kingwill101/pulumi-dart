// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mapping between this particular user and the type of access he has on shares on this device.
class const ShareAccessRightResponse({
  /// Type of access to be allowed on the share for this user.
  required final pulumi.Input<String> accessType,

  /// The share ID.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessType': accessType, 'shareId': shareId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeInput(map['accessType'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
