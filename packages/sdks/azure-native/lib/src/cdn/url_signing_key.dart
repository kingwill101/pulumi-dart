// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_signing_key_parameters.dart';

/// Url signing key
class const UrlSigningKey({
  /// Defines the customer defined key Id. This id will exist in the incoming request to indicate the key used to form the hash.
  required final pulumi.Input<String> keyId,

  /// Defines the parameters for using customer key vault for Url Signing Key.
  required final pulumi.Input<KeyVaultSigningKeyParameters> keySourceParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'keySourceParameters':
          pulumi.Input.mapInputValue<
            KeyVaultSigningKeyParameters,
            Map<String, dynamic>
          >(keySourceParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      keySourceParameters: pulumi.decodeObjectInput(
        map['keySourceParameters'],
        KeyVaultSigningKeyParameters.fromMap,
      ),
    );
  }
}
