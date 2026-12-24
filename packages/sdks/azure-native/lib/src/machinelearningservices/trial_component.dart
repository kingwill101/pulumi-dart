import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_resource_configuration.dart';
import 'mpi.dart';
import 'py_torch.dart';
import 'tensor_flow.dart';

/// Trial component definition.
class const TrialComponent({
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
  final pulumi.Input<JobResourceConfiguration?>? resources,
}) {
  /// Typed view of [distribution].
  pulumi.Output<TrialComponentDistributionUnion?>? get distributionValue =>
      switch (distribution) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<TrialComponentDistributionUnion?>(
            input,
            (value) => value == null
                ? null
                : TrialComponentDistributionUnion.fromValue(value),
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
            JobResourceConfiguration,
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
        JobResourceConfiguration.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'distributionType' wire property.
sealed class TrialComponentDistributionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TrialComponentDistributionUnion item => item,
    Mpi item => TrialComponentDistributionUnionAsMpi(item),
    PyTorch item => TrialComponentDistributionUnionAsPyTorch(item),
    TensorFlow item => TrialComponentDistributionUnionAsTensorFlow(item),
    Map map => pulumi.decodeObject(
      map,
      TrialComponentDistributionUnion.fromMap,
    ),
    _ => throw FormatException('Invalid TrialComponentDistributionUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['distributionType']) {
        'Mpi' => TrialComponentDistributionUnionAsMpi(Mpi.fromMap(map)),
        'PyTorch' => TrialComponentDistributionUnionAsPyTorch(
          PyTorch.fromMap(map),
        ),
        'TensorFlow' => TrialComponentDistributionUnionAsTensorFlow(
          TensorFlow.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown TrialComponentDistributionUnion discriminator',
        ),
      };
}

final class const TrialComponentDistributionUnionAsMpi(final Mpi value)
    extends TrialComponentDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {'distributionType': 'Mpi', ...value.toMap()};
}

final class const TrialComponentDistributionUnionAsPyTorch(final PyTorch value)
    extends TrialComponentDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'PyTorch',
    ...value.toMap(),
  };
}

final class const TrialComponentDistributionUnionAsTensorFlow(
  final TensorFlow value,
) extends TrialComponentDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'TensorFlow',
    ...value.toMap(),
  };
}
