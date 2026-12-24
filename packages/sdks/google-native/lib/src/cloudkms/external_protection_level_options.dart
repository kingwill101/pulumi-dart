// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExternalProtectionLevelOptions stores a group of additional fields for configuring a CryptoKeyVersion that are specific to the EXTERNAL protection level and EXTERNAL_VPC protection levels.
class const ExternalProtectionLevelOptions({
  /// The path to the external key material on the EKM when using EkmConnection e.g., "v0/my/key". Set this field instead of external_key_uri when using an EkmConnection.
  final pulumi.Input<String?>? ekmConnectionKeyPath,

  /// The URI for an external resource that this CryptoKeyVersion represents.
  final pulumi.Input<String?>? externalKeyUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ekmConnectionKeyPath': ?ekmConnectionKeyPath,
      'externalKeyUri': ?externalKeyUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ekmConnectionKeyPath: pulumi.decodeOptionalInput(
        map['ekmConnectionKeyPath'],
        pulumi.decodeString,
      ),
      externalKeyUri: pulumi.decodeOptionalInput(
        map['externalKeyUri'],
        pulumi.decodeString,
      ),
    );
  }
}
