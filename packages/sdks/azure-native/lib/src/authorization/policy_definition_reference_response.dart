// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_values_value_response.dart';

/// The policy definition reference.
class const PolicyDefinitionReferenceResponse({
  /// The version of the policy definition to use.
  final pulumi.Input<String?>? definitionVersion,

  /// The effective version of the policy definition in use. This is only present if requested via the $expand query parameter.
  required final pulumi.Input<String> effectiveDefinitionVersion,

  /// The name of the groups that this policy definition reference belongs to.
  final pulumi.Input<List<String>?>? groupNames,

  /// The latest version of the policy definition available. This is only present if requested via the $expand query parameter.
  required final pulumi.Input<String> latestDefinitionVersion,

  /// The parameter values for the referenced policy rule. The keys are the parameter names.
  final pulumi.Input<Map<String, ParameterValuesValueResponse>?>? parameters,

  /// The ID of the policy definition or policy set definition.
  required final pulumi.Input<String> policyDefinitionId,

  /// A unique id (within the policy set definition) for this policy definition reference.
  final pulumi.Input<String?>? policyDefinitionReferenceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitionVersion': ?definitionVersion,
      'effectiveDefinitionVersion': effectiveDefinitionVersion,
      'groupNames': ?groupNames,
      'latestDefinitionVersion': latestDefinitionVersion,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterValuesValueResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterValuesValueResponse,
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
      effectiveDefinitionVersion: pulumi.decodeInput(
        map['effectiveDefinitionVersion'],
        pulumi.decodeString,
      ),
      groupNames: pulumi.decodeOptionalInput(
        map['groupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      latestDefinitionVersion: pulumi.decodeInput(
        map['latestDefinitionVersion'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterValuesValueResponse.fromMap),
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
