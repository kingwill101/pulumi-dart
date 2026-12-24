// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AgentPlatformFunction resources.
class const AgentPlatformFunctionState({
  /// The name of the Agent Platform resource.
  final pulumi.Input<String?>? agentId,

  /// The region where the Agent Platform resource will be created.
  final pulumi.Input<String?>? description,

  /// The model to use for the Agent Platform resource.
  final pulumi.Input<String?>? faasName,

  /// The current status of the Agent Platform resource.
  final pulumi.Input<String?>? faasNamespace,

  /// The creation timestamp of the Agent Platform resource.
  final pulumi.Input<String?>? functionName,

  /// The unique identifier of the Agent Platform function.
  final pulumi.Input<String?>? functionUuid,

  /// The input schema of the Agent Platform resource.
  final pulumi.Input<String?>? inputSchema,

  /// The output schema of the Agent Platform resource.
  final pulumi.Input<String?>? outputSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'description': ?description,
      'faasName': ?faasName,
      'faasNamespace': ?faasNamespace,
      'functionName': ?functionName,
      'functionUuid': ?functionUuid,
      'inputSchema': ?inputSchema,
      'outputSchema': ?outputSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      faasName: pulumi.decodeOptionalInput(
        map['faasName'],
        pulumi.decodeString,
      ),
      faasNamespace: pulumi.decodeOptionalInput(
        map['faasNamespace'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionUuid: pulumi.decodeOptionalInput(
        map['functionUuid'],
        pulumi.decodeString,
      ),
      inputSchema: pulumi.decodeOptionalInput(
        map['inputSchema'],
        pulumi.decodeString,
      ),
      outputSchema: pulumi.decodeOptionalInput(
        map['outputSchema'],
        pulumi.decodeString,
      ),
    );
  }
}
