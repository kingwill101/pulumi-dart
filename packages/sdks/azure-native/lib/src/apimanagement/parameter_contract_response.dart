// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_example_contract_response.dart';

/// Operation parameters details.
class const ParameterContractResponse({
  /// Default parameter value.
  final pulumi.Input<String?>? defaultValue,

  /// Parameter description.
  final pulumi.Input<String?>? description,

  /// Exampled defined for the parameter.
  final pulumi.Input<Map<String, ParameterExampleContractResponse>?>? examples,

  /// Parameter name.
  required final pulumi.Input<String> name,

  /// Specifies whether parameter is required or not.
  final pulumi.Input<bool?>? required,

  /// Schema identifier.
  final pulumi.Input<String?>? schemaId,

  /// Parameter type.
  required final pulumi.Input<String> type,

  /// Type name defined by the schema.
  final pulumi.Input<String?>? typeName,

  /// Parameter values.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'description': ?description,
      'examples':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterExampleContractResponse>,
            Map<String, Map<String, dynamic>>
          >(
            examples,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterExampleContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'required': ?required,
      'schemaId': ?schemaId,
      'type': type,
      'typeName': ?typeName,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterExampleContractResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
