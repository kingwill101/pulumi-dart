// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preferences related to the Encryption.
class EncryptionPreferencesResponse {
  /// Defines secondary layer of software-based encryption enablement.
  final pulumi.Input<String?>? doubleEncryption;

  /// Defines Hardware level encryption (Only for disk)
  final pulumi.Input<String?>? hardwareEncryption;

  /// Creates a new [EncryptionPreferencesResponse].
  /// [doubleEncryption] Defines secondary layer of software-based encryption enablement.
  /// [hardwareEncryption] Defines Hardware level encryption (Only for disk)
  new({pulumi.Input<String?>? doubleEncryption, this.hardwareEncryption})
    : doubleEncryption = doubleEncryption ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doubleEncryption': ?doubleEncryption,
      'hardwareEncryption': ?hardwareEncryption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleEncryption: pulumi.decodeOptionalInput(
        map['doubleEncryption'],
        pulumi.decodeString,
      ),
      hardwareEncryption: pulumi.decodeOptionalInput(
        map['hardwareEncryption'],
        pulumi.decodeString,
      ),
    );
  }
}
