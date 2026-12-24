// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_agent_platform_function_agent_platform_function_args_doc}
/// The set of arguments for AgentPlatformFunction.
/// {@endtemplate}
/// {@macro pulumi_index_agent_platform_function_agent_platform_function_args_doc}
class const AgentPlatformFunctionArgs({
  /// The name of the Agent Platform resource.
  required final pulumi.Input<String> agentId,

  /// The region where the Agent Platform resource will be created.
  required final pulumi.Input<String> description,

  /// The model to use for the Agent Platform resource.
  final pulumi.Input<String?>? faasName,

  /// The current status of the Agent Platform resource.
  required final pulumi.Input<String> faasNamespace,

  /// The creation timestamp of the Agent Platform resource.
  required final pulumi.Input<String> functionName,

  /// The input schema of the Agent Platform resource.
  required final pulumi.Input<String> inputSchema,

  /// The output schema of the Agent Platform resource.
  final pulumi.Input<String?>? outputSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'description': description,
      'faasName': ?faasName,
      'faasNamespace': faasNamespace,
      'functionName': functionName,
      'inputSchema': inputSchema,
      'outputSchema': ?outputSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      faasName: pulumi.decodeOptionalInput(
        map['faasName'],
        pulumi.decodeString,
      ),
      faasNamespace: pulumi.decodeInput(
        map['faasNamespace'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      inputSchema: pulumi.decodeInput(map['inputSchema'], pulumi.decodeString),
      outputSchema: pulumi.decodeOptionalInput(
        map['outputSchema'],
        pulumi.decodeString,
      ),
    );
  }
}
