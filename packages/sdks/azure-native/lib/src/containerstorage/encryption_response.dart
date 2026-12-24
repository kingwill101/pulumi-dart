// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';

/// Encryption key properties for the pool.
class const EncryptionResponse({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// The name of the key vault key.
  required final pulumi.Input<String> keyName,

  /// The URI of the key vault.
  required final pulumi.Input<String> keyVaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyName': keyName,
      'keyVaultUri': keyVaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
    );
  }
}
