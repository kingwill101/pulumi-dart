import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_resource_configuration_response.dart';
import 'mpi_response.dart';
import 'py_torch_response.dart';
import 'tensor_flow_response.dart';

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
  /// Typed view of [distribution].
  pulumi.Output<TrialComponentResponseDistributionUnion?>?
  get distributionValue => switch (distribution) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<TrialComponentResponseDistributionUnion?>(
        input,
        (value) => value == null
            ? null
            : TrialComponentResponseDistributionUnion.fromValue(value),
      ),
  };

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

/// Typed variants selected by the 'distributionType' wire property.
sealed class TrialComponentResponseDistributionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TrialComponentResponseDistributionUnion item => item,
    MpiResponse item => TrialComponentResponseDistributionUnionAsMpiResponse(
      item,
    ),
    PyTorchResponse item =>
      TrialComponentResponseDistributionUnionAsPyTorchResponse(item),
    TensorFlowResponse item =>
      TrialComponentResponseDistributionUnionAsTensorFlowResponse(item),
    Map map => pulumi.decodeObject(
      map,
      TrialComponentResponseDistributionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid TrialComponentResponseDistributionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['distributionType']) {
        'Mpi' => TrialComponentResponseDistributionUnionAsMpiResponse(
          MpiResponse.fromMap(map),
        ),
        'PyTorch' => TrialComponentResponseDistributionUnionAsPyTorchResponse(
          PyTorchResponse.fromMap(map),
        ),
        'TensorFlow' =>
          TrialComponentResponseDistributionUnionAsTensorFlowResponse(
            TensorFlowResponse.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown TrialComponentResponseDistributionUnion discriminator',
        ),
      };
}

final class const TrialComponentResponseDistributionUnionAsMpiResponse(
  final MpiResponse value,
) extends TrialComponentResponseDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {'distributionType': 'Mpi', ...value.toMap()};
}

final class const TrialComponentResponseDistributionUnionAsPyTorchResponse(
  final PyTorchResponse value,
) extends TrialComponentResponseDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'PyTorch',
    ...value.toMap(),
  };
}

final class const TrialComponentResponseDistributionUnionAsTensorFlowResponse(
  final TensorFlowResponse value,
) extends TrialComponentResponseDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'TensorFlow',
    ...value.toMap(),
  };
}
