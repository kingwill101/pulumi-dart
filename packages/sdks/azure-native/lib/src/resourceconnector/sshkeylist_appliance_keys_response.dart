// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Appliance SSHKey definition.
class const SSHKeylistApplianceKeysResponse({
  /// Certificate associated with the public key if the key is signed.
  required final pulumi.Input<String> certificate,

  /// Certificate creation timestamp (Unix).
  required final pulumi.Input<double> creationTimeStamp,

  /// Certificate expiration timestamp (Unix).
  required final pulumi.Input<double> expirationTimeStamp,

  /// Private Key.
  required final pulumi.Input<String> privateKey,

  /// Public Key.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'creationTimeStamp': creationTimeStamp,
      'expirationTimeStamp': expirationTimeStamp,
      'privateKey': privateKey,
      'publicKey': publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      creationTimeStamp: pulumi.decodeInput(
        map['creationTimeStamp'],
        pulumi.decodeNumber,
      ),
      expirationTimeStamp: pulumi.decodeInput(
        map['expirationTimeStamp'],
        pulumi.decodeNumber,
      ),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
