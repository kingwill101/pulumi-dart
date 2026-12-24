// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_code_interpreter_certificate.dart';
import 'agentcore_code_interpreter_network_configuration.dart';
import 'agentcore_code_interpreter_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_code_interpreter_agentcore_code_interpreter_args_doc}
/// The set of arguments for AgentcoreCodeInterpreter.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_code_interpreter_agentcore_code_interpreter_args_doc}
class const AgentcoreCodeInterpreterArgs({
  /// Certificates to install in the code interpreter. Between 1 and 200 blocks are supported. See `certificate` below.
  final pulumi.Input<List<AgentcoreCodeInterpreterCertificate>?>? certificates,

  /// Description of the code interpreter.
  final pulumi.Input<String?>? description,

  /// ARN of the IAM role that the code interpreter assumes for execution.
  final pulumi.Input<String?>? executionRoleArn,

  /// Name of the code interpreter.
  final pulumi.Input<String?>? name,

  /// Network configuration for the code interpreter. See `networkConfiguration` below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<AgentcoreCodeInterpreterNetworkConfiguration>
  networkConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentcoreCodeInterpreterTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreCodeInterpreterCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreCodeInterpreterCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'executionRoleArn': ?executionRoleArn,
      'name': ?name,
      'networkConfiguration':
          pulumi.Input.mapInputValue<
            AgentcoreCodeInterpreterNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreCodeInterpreterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreCodeInterpreterCertificate.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeObjectInput(
        map['networkConfiguration'],
        AgentcoreCodeInterpreterNetworkConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreCodeInterpreterTimeouts.fromMap,
      ),
    );
  }
}
