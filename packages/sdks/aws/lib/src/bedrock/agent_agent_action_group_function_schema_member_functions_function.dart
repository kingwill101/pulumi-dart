// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_action_group_function_schema_member_functions_function_parameter.dart';

class const AgentAgentActionGroupFunctionSchemaMemberFunctionsFunction({
  /// Description of the function and its purpose.
  final pulumi.Input<String?>? description,

  /// Name for the function.
  required final pulumi.Input<String> name,

  /// Parameters that the agent elicits from the user to fulfill the function. See `parameters` Block for details.
  final pulumi.Input<
    List<AgentAgentActionGroupFunctionSchemaMemberFunctionsFunctionParameter>?
  >?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentAgentActionGroupFunctionSchemaMemberFunctionsFunctionParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentActionGroupFunctionSchemaMemberFunctionsFunctionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentActionGroupFunctionSchemaMemberFunctionsFunctionParameter
              .fromMap,
        ),
      ),
    );
  }
}
