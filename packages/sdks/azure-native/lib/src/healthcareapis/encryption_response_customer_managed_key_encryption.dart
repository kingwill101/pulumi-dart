// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption settings for the customer-managed key
class const EncryptionResponseCustomerManagedKeyEncryption({
  /// The URL of the key to use for encryption
  final pulumi.Input<String?>? keyEncryptionKeyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyEncryptionKeyUrl': ?keyEncryptionKeyUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyEncryptionKeyUrl: pulumi.decodeOptionalInput(
        map['keyEncryptionKeyUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
