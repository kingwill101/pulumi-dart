// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_parameter_reference.dart';

/// The value or how to get a value for an extension config property.
class const DeploymentExtensionConfigItem({
  /// The key vault reference of the config item.
  final pulumi.Input<KeyVaultParameterReference?>? keyVaultReference,

  /// The value of the config item. The type is determined by the extension config schema.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultReference':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultParameterReference,
            Map<String, dynamic>
          >(keyVaultReference, (value) => value.toMap()),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultReference: pulumi.decodeOptionalObjectInput(
        map['keyVaultReference'],
        KeyVaultParameterReference.fromMap,
      ),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
