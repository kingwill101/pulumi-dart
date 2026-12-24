// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition.dart';
import 'agent_flow_timeouts.dart';

/// {@template pulumi_bedrock_agent_flow_agent_flow_args_doc}
/// The set of arguments for AgentFlow.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agent_flow_agent_flow_args_doc}
class const AgentFlowArgs({
  /// ARN of the KMS key to encrypt the flow.
  final pulumi.Input<String?>? customerEncryptionKeyArn,

  /// Nodes and connections between nodes in the flow. See `definition` Block for details.
  final pulumi.Input<AgentFlowDefinition?>? definition,

  /// Description for the flow.
  final pulumi.Input<String?>? description,

  /// ARN of the service role with permissions to create and manage a flow. For more information, see [Create a service role for flows in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html) in the Amazon Bedrock User Guide.
  required final pulumi.Input<String> executionRoleArn,

  /// Name for the flow.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentFlowTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerEncryptionKeyArn': ?customerEncryptionKeyArn,
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'description': ?description,
      'executionRoleArn': executionRoleArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerEncryptionKeyArn: pulumi.decodeOptionalInput(
        map['customerEncryptionKeyArn'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        AgentFlowDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentFlowTimeouts.fromMap,
      ),
    );
  }
}
