// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_principal_policy_simulation_result_matched_statement.dart';

class const GetPrincipalPolicySimulationResult({
  /// The name of the single IAM action used for this particular request.
  required final pulumi.Input<String> actionName,

  /// `true` if `decision` is "allowed", and `false` otherwise.
  required final pulumi.Input<bool> allowed,

  /// The raw decision determined from all of the policies in scope; either "allowed", "explicitDeny", or "implicitDeny".
  required final pulumi.Input<String> decision,

  /// A map of arbitrary metadata entries returned by the policy simulator for this request.
  required final pulumi.Input<Map<String, String>> decisionDetails,

  /// A nested set of objects describing which policies contained statements that were relevant to this simulation request. Each object has attributes `sourcePolicyId` and `sourcePolicyType` to identify one of the policies.
  required final pulumi.Input<
    List<GetPrincipalPolicySimulationResultMatchedStatement>
  >
  matchedStatements,

  /// A set of context keys (or condition keys) that were needed by some of the policies contributing to this result but not specified using a `context` block in the configuration. Missing or incorrect context keys will typically cause a simulated request to be disallowed.
  required final pulumi.Input<List<String>> missingContextKeys,

  /// ARN of the resource that was used for this particular request. When you specify multiple actions and multiple resource ARNs, that causes a separate policy request for each combination of unique action and resource.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'allowed': allowed,
      'decision': decision,
      'decisionDetails': decisionDetails,
      'matchedStatements':
          pulumi.Input.mapInputValue<
            List<GetPrincipalPolicySimulationResultMatchedStatement>,
            List<Map<String, dynamic>>
          >(
            matchedStatements,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrincipalPolicySimulationResultMatchedStatement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'missingContextKeys': missingContextKeys,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      allowed: pulumi.decodeInput(map['allowed'], pulumi.decodeBool),
      decision: pulumi.decodeInput(map['decision'], pulumi.decodeString),
      decisionDetails: pulumi.decodeInput(
        map['decisionDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      matchedStatements: pulumi.decodeInput(
        map['matchedStatements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrincipalPolicySimulationResultMatchedStatement.fromMap,
        ),
      ),
      missingContextKeys: pulumi.decodeInput(
        map['missingContextKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
