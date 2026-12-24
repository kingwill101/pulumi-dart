// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupPolicySetDefinitionPolicyDefinitionReference({
  /// Parameter values for the references Policy Definition in JSON format.
  final pulumi.Input<String?>? parameterValues,

  /// The ID of the Policy Definition to include in this Policy Set Definition.
  required final pulumi.Input<String> policyDefinitionId,

  /// Specifies a list of Policy Definition Groups names that this Policy Definition Reference belongs to.
  final pulumi.Input<List<String>?>? policyGroupNames,

  /// A unique ID within this Policy Set Definition for this Policy Definition Reference.
  final pulumi.Input<String?>? referenceId,

  /// The version of the Policy Definition to use.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterValues': ?parameterValues,
      'policyDefinitionId': policyDefinitionId,
      'policyGroupNames': ?policyGroupNames,
      'referenceId': ?referenceId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
      policyDefinitionId: pulumi.decodeInput(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      policyGroupNames: pulumi.decodeOptionalInput(
        map['policyGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
