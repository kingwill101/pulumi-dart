// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_parameter_reference_response.dart';

/// The value or how to get a value for an extension config property.
class const DeploymentExtensionConfigItemResponse({
  /// The key vault reference of the config item.
  final pulumi.Input<KeyVaultParameterReferenceResponse?>? keyVaultReference,

  /// The type of the value.
  required final pulumi.Input<String> type,

  /// The value of the config item. The type is determined by the extension config schema.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultReference':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultParameterReferenceResponse,
            Map<String, dynamic>
          >(keyVaultReference, (value) => value.toMap()),
      'type': type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultReference: pulumi.decodeOptionalObjectInput(
        map['keyVaultReference'],
        KeyVaultParameterReferenceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
