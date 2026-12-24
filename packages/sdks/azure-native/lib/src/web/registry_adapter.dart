// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_reference_with_status.dart';

/// Server farm registry adapter configuration.
class const RegistryAdapter({
  /// Key vault reference to the value that will be placed in the registry location
  final pulumi.Input<KeyVaultReferenceWithStatus?>? keyVaultSecretReference,

  /// Registry key for the adapter.
  final pulumi.Input<String?>? registryKey,

  /// Type of the registry adapter.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultSecretReference':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultReferenceWithStatus,
            Map<String, dynamic>
          >(keyVaultSecretReference, (value) => value.toMap()),
      'registryKey': ?registryKey,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultSecretReference: pulumi.decodeOptionalObjectInput(
        map['keyVaultSecretReference'],
        KeyVaultReferenceWithStatus.fromMap,
      ),
      registryKey: pulumi.decodeOptionalInput(
        map['registryKey'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
