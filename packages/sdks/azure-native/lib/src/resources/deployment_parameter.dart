// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_parameter_reference.dart';

/// Deployment parameter for the template.
class const DeploymentParameter({
  /// Input expression to the parameter.
  final pulumi.Input<String?>? expression,

  /// Azure Key Vault parameter reference.
  final pulumi.Input<KeyVaultParameterReference?>? reference,

  /// Type of the value.
  final pulumi.Input<String?>? type,

  /// Input value to the parameter.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': ?expression,
      'reference':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultParameterReference,
            Map<String, dynamic>
          >(reference, (value) => value.toMap()),
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      reference: pulumi.decodeOptionalObjectInput(
        map['reference'],
        KeyVaultParameterReference.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
