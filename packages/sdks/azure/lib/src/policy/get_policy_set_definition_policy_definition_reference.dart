// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPolicySetDefinitionPolicyDefinitionReference({
  /// The parameter values for the referenced policy rule. This field is a JSON object.
  required final pulumi.Input<String> parameterValues,

  /// The mapping of the parameter values for the referenced policy rule. The keys are the parameter names.
  required final pulumi.Input<Map<String, String>> parameters,

  /// The ID of the policy definition or policy set definition that is included in this policy set definition.
  required final pulumi.Input<String> policyDefinitionId,

  /// The list of names of the policy definition groups that this policy definition reference belongs to.
  required final pulumi.Input<List<String>> policyGroupNames,

  /// The unique ID within this policy set definition for this policy definition reference.
  required final pulumi.Input<String> referenceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterValues': parameterValues,
      'parameters': parameters,
      'policyDefinitionId': policyDefinitionId,
      'policyGroupNames': policyGroupNames,
      'referenceId': referenceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterValues: pulumi.decodeInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      policyDefinitionId: pulumi.decodeInput(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      policyGroupNames: pulumi.decodeInput(
        map['policyGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      referenceId: pulumi.decodeInput(map['referenceId'], pulumi.decodeString),
    );
  }
}
