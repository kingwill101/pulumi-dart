// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_action_group_function_schema_member_functions_function.dart';

class const AgentAgentActionGroupFunctionSchemaMemberFunctions({
  /// Functions that each define an action in the action group. See `functions` Block for details.
  final pulumi.Input<
    List<AgentAgentActionGroupFunctionSchemaMemberFunctionsFunction>?
  >?
  functions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAgentActionGroupFunctionSchemaMemberFunctionsFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentActionGroupFunctionSchemaMemberFunctionsFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentActionGroupFunctionSchemaMemberFunctionsFunction.fromMap,
        ),
      ),
    );
  }
}
