// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExternalProtectionLevelOptions stores a group of additional fields for configuring a CryptoKeyVersion that are specific to the EXTERNAL protection level and EXTERNAL_VPC protection levels.
class const ExternalProtectionLevelOptionsResponse({
  /// The path to the external key material on the EKM when using EkmConnection e.g., "v0/my/key". Set this field instead of external_key_uri when using an EkmConnection.
  required final pulumi.Input<String> ekmConnectionKeyPath,

  /// The URI for an external resource that this CryptoKeyVersion represents.
  required final pulumi.Input<String> externalKeyUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ekmConnectionKeyPath': ekmConnectionKeyPath,
      'externalKeyUri': externalKeyUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ekmConnectionKeyPath: pulumi.decodeInput(
        map['ekmConnectionKeyPath'],
        pulumi.decodeString,
      ),
      externalKeyUri: pulumi.decodeInput(
        map['externalKeyUri'],
        pulumi.decodeString,
      ),
    );
  }
}
