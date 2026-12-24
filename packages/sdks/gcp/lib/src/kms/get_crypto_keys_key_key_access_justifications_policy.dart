// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCryptoKeysKeyKeyAccessJustificationsPolicy({
  /// The list of allowed reasons for access to this CryptoKey. Zero allowed
  /// access reasons means all encrypt, decrypt, and sign operations for
  /// this CryptoKey will fail.
  required final pulumi.Input<List<String>> allowedAccessReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedAccessReasons': allowedAccessReasons};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAccessReasons: pulumi.decodeInput(
        map['allowedAccessReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
