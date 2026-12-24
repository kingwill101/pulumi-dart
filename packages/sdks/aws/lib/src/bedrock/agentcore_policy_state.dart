// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_policy_definition.dart';
import 'agentcore_policy_timeouts.dart';

/// Input properties used for looking up and filtering AgentcorePolicy resources.
class const AgentcorePolicyState({
  /// Policy definition. See `definition` Block for details.
  final pulumi.Input<AgentcorePolicyDefinition?>? definition,

  /// Description of the policy.
  final pulumi.Input<String?>? description,

  /// Name of the policy. Must be 1-48 characters and match the pattern `^[A-Za-z][A-Za-z0-9_]*$`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// ARN of the Policy.
  final pulumi.Input<String?>? policyArn,

  /// Identifier of the Policy Engine that owns this policy. Changing this forces a new resource to be created.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? policyEngineId,

  /// Identifier of the Policy.
  final pulumi.Input<String?>? policyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<AgentcorePolicyTimeouts?>? timeouts,

  /// Controls whether validation findings cause policy creation or update to fail. Valid values: `FAIL_ON_ANY_FINDINGS`, `IGNORE_ALL_FINDINGS`. Defaults to `FAIL_ON_ANY_FINDINGS`.
  final pulumi.Input<String?>? validationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcorePolicyDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'policyArn': ?policyArn,
      'policyEngineId': ?policyEngineId,
      'policyId': ?policyId,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcorePolicyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'validationMode': ?validationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        AgentcorePolicyDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      policyEngineId: pulumi.decodeOptionalInput(
        map['policyEngineId'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcorePolicyTimeouts.fromMap,
      ),
      validationMode: pulumi.decodeOptionalInput(
        map['validationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
