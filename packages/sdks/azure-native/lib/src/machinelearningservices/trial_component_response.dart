// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_resource_configuration_response.dart';

/// Trial component definition.
class const TrialComponentResponse({
  /// ARM resource ID of the code asset.
  final pulumi.Input<String?>? codeId,

  /// [Required] The command to execute on startup of the job. eg. "python train.py"
  required final pulumi.Input<String> command,

  /// Distribution configuration of the job. If set, this should be one of Mpi, Tensorflow, PyTorch, or null.
  final pulumi.Input<dynamic>? distribution,

  /// [Required] The ARM resource ID of the Environment specification for the job.
  required final pulumi.Input<String> environmentId,

  /// Environment variables included in the job.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Compute Resource configuration for the job.
  final pulumi.Input<JobResourceConfigurationResponse?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeId': ?codeId,
      'command': command,
      'distribution': ?distribution,
      'environmentId': environmentId,
      'environmentVariables': ?environmentVariables,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            JobResourceConfigurationResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeId: pulumi.decodeOptionalInput(map['codeId'], pulumi.decodeString),
      command: pulumi.decodeInput(map['command'], pulumi.decodeString),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        (value) => value,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        JobResourceConfigurationResponse.fromMap,
      ),
    );
  }
}
