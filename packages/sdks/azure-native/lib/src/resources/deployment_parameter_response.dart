// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_parameter_reference_response.dart';

/// Deployment parameter for the template.
class const DeploymentParameterResponse({
  /// Azure Key Vault parameter reference.
  final pulumi.Input<KeyVaultParameterReferenceResponse?>? reference,

  /// Type of the value.
  final pulumi.Input<String?>? type,

  /// Input value to the parameter.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reference':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultParameterReferenceResponse,
            Map<String, dynamic>
          >(reference, (value) => value.toMap()),
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reference: pulumi.decodeOptionalObjectInput(
        map['reference'],
        KeyVaultParameterReferenceResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
