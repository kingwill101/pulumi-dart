// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEncryptionIdentity({
  /// The User Assigned Identity ID that is assigned to this Load Test Encryption.
  required final pulumi.Input<String> identityId,

  /// Type of Managed Service Identity that is assigned to this Load Test Encryption.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identityId': identityId, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityId: pulumi.decodeInput(map['identityId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
