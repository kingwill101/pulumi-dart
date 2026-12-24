// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_action_group_function_schema_member_functions.dart';

class const AgentAgentActionGroupFunctionSchema({
  /// List of functions. Each function describes an action in the action group. See `memberFunctions` Block for details.
  final pulumi.Input<AgentAgentActionGroupFunctionSchemaMemberFunctions?>?
  memberFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentActionGroupFunctionSchemaMemberFunctions,
            Map<String, dynamic>
          >(memberFunctions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberFunctions: pulumi.decodeOptionalObjectInput(
        map['memberFunctions'],
        AgentAgentActionGroupFunctionSchemaMemberFunctions.fromMap,
      ),
    );
  }
}
