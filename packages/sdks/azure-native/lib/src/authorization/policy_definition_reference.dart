// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_values_value.dart';

/// The policy definition reference.
class const PolicyDefinitionReference({
  /// The version of the policy definition to use.
  final pulumi.Input<String?>? definitionVersion,

  /// The name of the groups that this policy definition reference belongs to.
  final pulumi.Input<List<String>?>? groupNames,

  /// The parameter values for the referenced policy rule. The keys are the parameter names.
  final pulumi.Input<Map<String, ParameterValuesValue>?>? parameters,

  /// The ID of the policy definition or policy set definition.
  required final pulumi.Input<String> policyDefinitionId,

  /// A unique id (within the policy set definition) for this policy definition reference.
  final pulumi.Input<String?>? policyDefinitionReferenceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitionVersion': ?definitionVersion,
      'groupNames': ?groupNames,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterValuesValue>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterValuesValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyDefinitionId': policyDefinitionId,
      'policyDefinitionReferenceId': ?policyDefinitionReferenceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitionVersion: pulumi.decodeOptionalInput(
        map['definitionVersion'],
        pulumi.decodeString,
      ),
      groupNames: pulumi.decodeOptionalInput(
        map['groupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, ParameterValuesValue.fromMap),
      ),
      policyDefinitionId: pulumi.decodeInput(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceId: pulumi.decodeOptionalInput(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
    );
  }
}
