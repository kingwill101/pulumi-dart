// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';

/// Encryption key properties for the pool.
class const Encryption({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The name of the key vault key.
  required final pulumi.Input<String> keyName,

  /// The URI of the key vault.
  required final pulumi.Input<String> keyVaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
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
        ManagedServiceIdentity.fromMap,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
    );
  }
}
