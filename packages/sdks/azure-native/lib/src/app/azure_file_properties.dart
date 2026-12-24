// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_key_vault_properties.dart';

/// Azure File Properties.
class const AzureFileProperties({
  /// Access mode for storage
  final pulumi.Input<dynamic>? accessMode,

  /// Storage account key for azure file.
  final pulumi.Input<String?>? accountKey,

  /// Storage account key stored as an Azure Key Vault secret.
  final pulumi.Input<SecretKeyVaultProperties?>? accountKeyVaultProperties,

  /// Storage account name for azure file.
  final pulumi.Input<String?>? accountName,

  /// Azure file share name.
  final pulumi.Input<String?>? shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'accountKey': ?accountKey,
      'accountKeyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SecretKeyVaultProperties,
            Map<String, dynamic>
          >(accountKeyVaultProperties, (value) => value.toMap()),
      'accountName': ?accountName,
      'shareName': ?shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        (value) => value,
      ),
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountKeyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['accountKeyVaultProperties'],
        SecretKeyVaultProperties.fromMap,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
    );
  }
}
