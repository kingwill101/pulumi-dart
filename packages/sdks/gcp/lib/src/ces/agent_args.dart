// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_after_agent_callback.dart';
import 'agent_after_model_callback.dart';
import 'agent_after_tool_callback.dart';
import 'agent_before_agent_callback.dart';
import 'agent_before_model_callback.dart';
import 'agent_before_tool_callback.dart';
import 'agent_model_settings.dart';
import 'agent_remote_a2a_agent.dart';
import 'agent_remote_dialogflow_agent.dart';
import 'agent_toolset.dart';
import 'agent_transfer_rule.dart';

/// {@template pulumi_ces_agent_agent_args_doc}
/// The set of arguments for Agent.
/// {@endtemplate}
/// {@macro pulumi_ces_agent_agent_args_doc}
class const AgentArgs({
  /// The callbacks to execute after the agent is called.
  /// The provided callbacks are executed sequentially in the exact order they
  /// are given in the list. If a callback returns an overridden response,
  /// execution stops and any remaining callbacks are skipped.
  /// Structure is documented below.
  final pulumi.Input<List<AgentAfterAgentCallback>?>? afterAgentCallbacks,

  /// The callbacks to execute after the model is called. If there are multiple
  /// calls to the model, the callback will be executed multiple times.
  /// The provided callbacks are executed sequentially in the exact order they
  /// are given in the list. If a callback returns an overridden response,
  /// execution stops and any remaining callbacks are skipped.
  /// Structure is documented below.
  final pulumi.Input<List<AgentAfterModelCallback>?>? afterModelCallbacks,

  /// The callbacks to execute after the tool is invoked. If there are multiple
  /// tool invocations, the callback will be executed multiple times.
  /// The provided callbacks are executed sequentially in the exact order they
  /// are given in the list. If a callback returns an overridden response,
  /// execution stops and any remaining callbacks are skipped.
  /// Structure is documented below.
  final pulumi.Input<List<AgentAfterToolCallback>?>? afterToolCallbacks,

  /// The ID to use for the agent, which will become the final component of
  /// the agent's resource name. If not provided, a unique ID will be
  /// automatically assigned for the agent.
  final pulumi.Input<String?>? agentId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> app,

  /// The callbacks to execute before the agent is called.
  /// The provided callbacks are executed sequentially in the exact order they
  /// are given in the list. If a callback returns an overridden response,
  /// execution stops and any remaining callbacks are skipped.
  /// Structure is documented below.
  final pulumi.Input<List<AgentBeforeAgentCallback>?>? beforeAgentCallbacks,

  /// The callbacks to execute before the model is called. If there are multiple
  /// calls to the model, the callback will be executed multiple times.
  /// The provided callbacks are executed sequentially in the exact order they
  /// are given in the list. If a callback returns an overridden response,
  /// execution stops and any remaining callbacks are skipped.
  /// Structure is documented below.
  final pulumi.Input<List<AgentBeforeModelCallback>?>? beforeModelCallbacks,

  /// The callbacks to execute before the tool is invoked. If there are multiple
  /// tool invocations, the callback will be executed multiple times.
  /// The provided callbacks are executed sequentially in the exact order they
  /// are given in the list. If a callback returns an overridden response,
  /// execution stops and any remaining callbacks are skipped.
  /// Structure is documented below.
  final pulumi.Input<List<AgentBeforeToolCallback>?>? beforeToolCallbacks,

  /// List of child agents in the agent tree.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/agents/{agent}`
  final pulumi.Input<List<String>?>? childAgents,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human-readable description of the agent.
  final pulumi.Input<String?>? description,

  /// Display name of the agent.
  required final pulumi.Input<String> displayName,

  /// List of guardrails for the agent.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/guardrails/{guardrail}`
  final pulumi.Input<List<String>?>? guardrails,

  /// Instructions for the LLM model to guide the agent's behavior.
  final pulumi.Input<String?>? instruction,

  /// Default agent type. The agent uses instructions and callbacks specified in
  /// the agent to perform the task using a large language model.
  final pulumi.Input<Map<String, dynamic>?>? llmAgent,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<AgentModelSettings?>? modelSettings,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The agent which will transfer execution to a remote
  /// [A2A](https://github.com/a2aproject/A2A) agent.
  /// Structure is documented below.
  final pulumi.Input<AgentRemoteA2aAgent?>? remoteA2aAgent,

  /// The agent which will transfer execution to an existing remote
  /// [Dialogflow](https://cloud.google.com/dialogflow/cx/docs/concept/console-conversational-agents)
  /// agent flow. The corresponding Dialogflow agent will process subsequent user
  /// queries until the session ends or flow ends and the control is transferred
  /// back to the parent CES agent.
  /// Structure is documented below.
  final pulumi.Input<AgentRemoteDialogflowAgent?>? remoteDialogflowAgent,

  /// List of available tools for the agent.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/tools/{tool}`
  final pulumi.Input<List<String>?>? tools,

  /// List of toolsets for the agent.
  /// Structure is documented below.
  final pulumi.Input<List<AgentToolset>?>? toolsets,

  /// List of transfer rules for the agent.
  /// If multiple rules match, the first one in the list will be used.
  /// Structure is documented below.
  final pulumi.Input<List<AgentTransferRule>?>? transferRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterAgentCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAfterAgentCallback>,
            List<Map<String, dynamic>>
          >(
            afterAgentCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAfterAgentCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'afterModelCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAfterModelCallback>,
            List<Map<String, dynamic>>
          >(
            afterModelCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAfterModelCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'afterToolCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAfterToolCallback>,
            List<Map<String, dynamic>>
          >(
            afterToolCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAfterToolCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentId': ?agentId,
      'app': app,
      'beforeAgentCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentBeforeAgentCallback>,
            List<Map<String, dynamic>>
          >(
            beforeAgentCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentBeforeAgentCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'beforeModelCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentBeforeModelCallback>,
            List<Map<String, dynamic>>
          >(
            beforeModelCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentBeforeModelCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'beforeToolCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentBeforeToolCallback>,
            List<Map<String, dynamic>>
          >(
            beforeToolCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentBeforeToolCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'childAgents': ?childAgents,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'guardrails': ?guardrails,
      'instruction': ?instruction,
      'llmAgent': ?llmAgent,
      'location': location,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AgentModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'project': ?project,
      'remoteA2aAgent':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgent,
            Map<String, dynamic>
          >(remoteA2aAgent, (value) => value.toMap()),
      'remoteDialogflowAgent':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteDialogflowAgent,
            Map<String, dynamic>
          >(remoteDialogflowAgent, (value) => value.toMap()),
      'tools': ?tools,
      'toolsets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentToolset>,
            List<Map<String, dynamic>>
          >(
            toolsets,
            (value) =>
                pulumi.Input.encodeList<AgentToolset, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'transferRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentTransferRule>,
            List<Map<String, dynamic>>
          >(
            transferRules,
            (value) =>
                pulumi.Input.encodeList<
                  AgentTransferRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterAgentCallbacks: pulumi.decodeOptionalInput(
        map['afterAgentCallbacks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentAfterAgentCallback.fromMap),
      ),
      afterModelCallbacks: pulumi.decodeOptionalInput(
        map['afterModelCallbacks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentAfterModelCallback.fromMap),
      ),
      afterToolCallbacks: pulumi.decodeOptionalInput(
        map['afterToolCallbacks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentAfterToolCallback.fromMap),
      ),
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      app: pulumi.decodeInput(map['app'], pulumi.decodeString),
      beforeAgentCallbacks: pulumi.decodeOptionalInput(
        map['beforeAgentCallbacks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentBeforeAgentCallback.fromMap),
      ),
      beforeModelCallbacks: pulumi.decodeOptionalInput(
        map['beforeModelCallbacks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentBeforeModelCallback.fromMap),
      ),
      beforeToolCallbacks: pulumi.decodeOptionalInput(
        map['beforeToolCallbacks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentBeforeToolCallback.fromMap),
      ),
      childAgents: pulumi.decodeOptionalInput(
        map['childAgents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      guardrails: pulumi.decodeOptionalInput(
        map['guardrails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instruction: pulumi.decodeOptionalInput(
        map['instruction'],
        pulumi.decodeString,
      ),
      llmAgent: pulumi.decodeOptionalInput(
        map['llmAgent'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        AgentModelSettings.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      remoteA2aAgent: pulumi.decodeOptionalObjectInput(
        map['remoteA2aAgent'],
        AgentRemoteA2aAgent.fromMap,
      ),
      remoteDialogflowAgent: pulumi.decodeOptionalObjectInput(
        map['remoteDialogflowAgent'],
        AgentRemoteDialogflowAgent.fromMap,
      ),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      toolsets: pulumi.decodeOptionalInput(
        map['toolsets'],
        (value) => pulumi.decodeObjectList(value, AgentToolset.fromMap),
      ),
      transferRules: pulumi.decodeOptionalInput(
        map['transferRules'],
        (value) => pulumi.decodeObjectList(value, AgentTransferRule.fromMap),
      ),
    );
  }
}
