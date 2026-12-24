// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_reference_with_status_response.dart';

/// Server farm storage mount configuration.
class const StorageMountResponse({
  /// KV reference to the credentials to connect to the share.
  final pulumi.Input<KeyVaultReferenceWithStatusResponse?>?
  credentialsKeyVaultReference,

  /// Path on worker where storage will be mounted.
  final pulumi.Input<String?>? destinationPath,

  /// Name of the storage mount.
  final pulumi.Input<String?>? name,

  /// Source of the fileshare/storage.
  final pulumi.Input<String?>? source,

  /// Type of the storage mount.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsKeyVaultReference':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultReferenceWithStatusResponse,
            Map<String, dynamic>
          >(credentialsKeyVaultReference, (value) => value.toMap()),
      'destinationPath': ?destinationPath,
      'name': ?name,
      'source': ?source,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsKeyVaultReference: pulumi.decodeOptionalObjectInput(
        map['credentialsKeyVaultReference'],
        KeyVaultReferenceWithStatusResponse.fromMap,
      ),
      destinationPath: pulumi.decodeOptionalInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
