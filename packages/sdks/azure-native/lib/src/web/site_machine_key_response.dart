// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MachineKey of an app.
class const SiteMachineKeyResponse({
  /// Algorithm used for decryption.
  final pulumi.Input<String?>? decryption,

  /// Decryption key.
  final pulumi.Input<String?>? decryptionKey,

  /// MachineKey validation.
  final pulumi.Input<String?>? validation,

  /// Validation key.
  final pulumi.Input<String?>? validationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'decryption': ?decryption,
      'decryptionKey': ?decryptionKey,
      'validation': ?validation,
      'validationKey': ?validationKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      decryption: pulumi.decodeOptionalInput(
        map['decryption'],
        pulumi.decodeString,
      ),
      decryptionKey: pulumi.decodeOptionalInput(
        map['decryptionKey'],
        pulumi.decodeString,
      ),
      validation: pulumi.decodeOptionalInput(
        map['validation'],
        pulumi.decodeString,
      ),
      validationKey: pulumi.decodeOptionalInput(
        map['validationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
