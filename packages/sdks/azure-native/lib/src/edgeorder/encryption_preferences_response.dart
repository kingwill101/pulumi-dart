// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preferences related to the double encryption.
class const EncryptionPreferencesResponse({
  /// Double encryption status as entered by the customer. It is compulsory to give this parameter if the 'Deny' or 'Disabled' policy is configured.
  final pulumi.Input<String?>? doubleEncryptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'doubleEncryptionStatus': ?doubleEncryptionStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleEncryptionStatus: pulumi.decodeOptionalInput(
        map['doubleEncryptionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
