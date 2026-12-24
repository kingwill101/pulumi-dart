// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// The encryption key details for the integration service environment.
class const IntegrationServiceEnvironmenEncryptionKeyReference({
  /// Gets the key name in the Key Vault.
  final pulumi.Input<String?>? keyName,

  /// The key vault reference.
  final pulumi.Input<ResourceReference?>? keyVault,

  /// Gets the version of the key specified in the keyName property.
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        ResourceReference.fromMap,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
