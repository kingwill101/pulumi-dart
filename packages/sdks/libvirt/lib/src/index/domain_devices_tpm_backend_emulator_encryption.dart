// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesTpmBackendEmulatorEncryption({
  /// Sets the secret used for the encryption configuration for the emulator TPM backend.
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secret': secret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(secret: pulumi.decodeInput(map['secret'], pulumi.decodeString));
  }
}
