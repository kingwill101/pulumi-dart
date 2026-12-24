// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// Customer Certificate used for https
class const CustomerCertificateParameters({
  /// Resource reference to the Azure Key Vault certificate. Expected to be in format of /subscriptions/{​​​​​​​​​subscriptionId}​​​​​​​​​/resourceGroups/{​​​​​​​​​resourceGroupName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​/providers/Microsoft.KeyVault/vaults/{vaultName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​/secrets/{certificateName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​
  required final pulumi.Input<ResourceReference> secretSource,

  /// Version of the secret to be used
  final pulumi.Input<String?>? secretVersion,

  /// The type of the secret resource.
  /// Expected value is 'CustomerCertificate'.
  required final pulumi.Input<String> type,

  /// Whether to use the latest version for the certificate
  final pulumi.Input<bool?>? useLatestVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretSource':
          pulumi.Input.mapInputValue<ResourceReference, Map<String, dynamic>>(
            secretSource,
            (value) => value.toMap(),
          ),
      'secretVersion': ?secretVersion,
      'type': type,
      'useLatestVersion': ?useLatestVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretSource: pulumi.decodeObjectInput(
        map['secretSource'],
        ResourceReference.fromMap,
      ),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useLatestVersion: pulumi.decodeOptionalInput(
        map['useLatestVersion'],
        pulumi.decodeBool,
      ),
    );
  }
}
