// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_properties.dart';

/// The encryption settings for a configuration store.
class const PropertiesEncryption({
  /// Key vault properties.
  final pulumi.Input<KeyVaultProperties?>? keyVault,

  /// The state of onboarding, which only appears in the response.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        KeyVaultProperties.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
