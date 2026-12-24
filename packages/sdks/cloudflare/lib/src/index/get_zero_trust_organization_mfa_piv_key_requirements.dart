// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustOrganizationMfaPivKeyRequirements({
  /// Defines when a PIN is required to use the SSH key. Valid values: `never` (no PIN required), `once` (PIN required once per session), `always` (PIN required for each use).
  /// Available values: "never", "once", "always".
  required final pulumi.Input<String> pinPolicy,

  /// Requires the PIV key to be stored on a FIPS 140-2 Level 1 or higher validated device.
  required final pulumi.Input<bool> requireFipsDevice,

  /// Specifies the allowed SSH key sizes in bits. Valid sizes depend on key type. Ed25519 has a fixed key size and does not accept this parameter.
  required final pulumi.Input<List<int>> sshKeySizes,

  /// Specifies the allowed SSH key types. Valid values are `ecdsa`, `ed25519`, and `rsa`.
  required final pulumi.Input<List<String>> sshKeyTypes,

  /// Defines when physical touch is required to use the SSH key. Valid values: `never` (no touch required), `always` (touch required for each use), `cached` (touch cached for 15 seconds).
  /// Available values: "never", "always", "cached".
  required final pulumi.Input<String> touchPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pinPolicy': pinPolicy,
      'requireFipsDevice': requireFipsDevice,
      'sshKeySizes': sshKeySizes,
      'sshKeyTypes': sshKeyTypes,
      'touchPolicy': touchPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pinPolicy: pulumi.decodeInput(map['pinPolicy'], pulumi.decodeString),
      requireFipsDevice: pulumi.decodeInput(
        map['requireFipsDevice'],
        pulumi.decodeBool,
      ),
      sshKeySizes: pulumi.decodeInput(
        map['sshKeySizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      sshKeyTypes: pulumi.decodeInput(
        map['sshKeyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      touchPolicy: pulumi.decodeInput(map['touchPolicy'], pulumi.decodeString),
    );
  }
}
