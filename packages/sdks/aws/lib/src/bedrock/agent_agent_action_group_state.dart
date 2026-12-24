// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_action_group_action_group_executor.dart';
import 'agent_agent_action_group_api_schema.dart';
import 'agent_agent_action_group_function_schema.dart';
import 'agent_agent_action_group_timeouts.dart';

/// Input properties used for looking up and filtering AgentAgentActionGroup resources.
class const AgentAgentActionGroupState({
  /// ARN of the Lambda function containing the business logic that is carried out upon invoking the action or custom control method for handling the information elicited from the user. See `actionGroupExecutor` Block for details.
  final pulumi.Input<AgentAgentActionGroupActionGroupExecutor?>?
  actionGroupExecutor,

  /// Unique identifier of the action group.
  final pulumi.Input<String?>? actionGroupId,

  /// Name of the action group.
  final pulumi.Input<String?>? actionGroupName,

  /// Whether the action group is available for the agent to invoke or not when sending an [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html) request. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? actionGroupState,

  /// Unique identifier of the agent for which to create the action group.
  final pulumi.Input<String?>? agentId,

  /// Version of the agent for which to create the action group. Valid values: `DRAFT`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? agentVersion,

  /// Either details about the S3 object containing the OpenAPI schema for the action group or the JSON or YAML-formatted payload defining the schema. For more information, see [Action group OpenAPI schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html). See `apiSchema` Block for details.
  final pulumi.Input<AgentAgentActionGroupApiSchema?>? apiSchema,

  /// Description of the action group.
  final pulumi.Input<String?>? description,

  /// Function schema for the action group. Each function represents an action in an action group. See `functionSchema` Block for details.
  final pulumi.Input<AgentAgentActionGroupFunctionSchema?>? functionSchema,

  /// To allow your agent to request the user for additional information when trying to complete a task, set this argument to `AMAZON.UserInput`. You must leave the `description`, `apiSchema`, and `actionGroupExecutor` arguments blank for this action group. Valid values: `AMAZON.UserInput`.
  final pulumi.Input<String?>? parentActionGroupSignature,

  /// Whether to prepare the agent after creation or modification. Defaults to `true`.
  final pulumi.Input<bool?>? prepareAgent,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to skip the in-use check when deleting the action group. Defaults to `false`.
  final pulumi.Input<bool?>? skipResourceInUseCheck,
  final pulumi.Input<AgentAgentActionGroupTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupExecutor':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentActionGroupActionGroupExecutor,
            Map<String, dynamic>
          >(actionGroupExecutor, (value) => value.toMap()),
      'actionGroupId': ?actionGroupId,
      'actionGroupName': ?actionGroupName,
      'actionGroupState': ?actionGroupState,
      'agentId': ?agentId,
      'agentVersion': ?agentVersion,
      'apiSchema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentActionGroupApiSchema,
            Map<String, dynamic>
          >(apiSchema, (value) => value.toMap()),
      'description': ?description,
      'functionSchema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentActionGroupFunctionSchema,
            Map<String, dynamic>
          >(functionSchema, (value) => value.toMap()),
      'parentActionGroupSignature': ?parentActionGroupSignature,
      'prepareAgent': ?prepareAgent,
      'region': ?region,
      'skipResourceInUseCheck': ?skipResourceInUseCheck,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentActionGroupTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupExecutor: pulumi.decodeOptionalObjectInput(
        map['actionGroupExecutor'],
        AgentAgentActionGroupActionGroupExecutor.fromMap,
      ),
      actionGroupId: pulumi.decodeOptionalInput(
        map['actionGroupId'],
        pulumi.decodeString,
      ),
      actionGroupName: pulumi.decodeOptionalInput(
        map['actionGroupName'],
        pulumi.decodeString,
      ),
      actionGroupState: pulumi.decodeOptionalInput(
        map['actionGroupState'],
        pulumi.decodeString,
      ),
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      apiSchema: pulumi.decodeOptionalObjectInput(
        map['apiSchema'],
        AgentAgentActionGroupApiSchema.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functionSchema: pulumi.decodeOptionalObjectInput(
        map['functionSchema'],
        AgentAgentActionGroupFunctionSchema.fromMap,
      ),
      parentActionGroupSignature: pulumi.decodeOptionalInput(
        map['parentActionGroupSignature'],
        pulumi.decodeString,
      ),
      prepareAgent: pulumi.decodeOptionalInput(
        map['prepareAgent'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipResourceInUseCheck: pulumi.decodeOptionalInput(
        map['skipResourceInUseCheck'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentAgentActionGroupTimeouts.fromMap,
      ),
    );
  }
}
