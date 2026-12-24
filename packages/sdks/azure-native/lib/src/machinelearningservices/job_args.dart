import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_mljob.dart';
import 'command_job.dart';
import 'pipeline_job.dart';
import 'spark_job.dart';
import 'sweep_job.dart';

/// {@template pulumi_machinelearningservices_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_job_args_doc}
class const JobArgs({
  /// The name and identifier for the Job. This is case-sensitive.
  final pulumi.Input<String?>? id,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<JobArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<JobArgsPropertiesUnion>(
        properties,
        JobArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'jobType' wire property.
sealed class JobArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JobArgsPropertiesUnion item => item,
    AutoMLJob item => JobArgsPropertiesUnionAsAutoMLJob(item),
    CommandJob item => JobArgsPropertiesUnionAsCommandJob(item),
    PipelineJob item => JobArgsPropertiesUnionAsPipelineJob(item),
    SparkJob item => JobArgsPropertiesUnionAsSparkJob(item),
    SweepJob item => JobArgsPropertiesUnionAsSweepJob(item),
    Map map => pulumi.decodeObject(map, JobArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid JobArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'AutoML' => JobArgsPropertiesUnionAsAutoMLJob(AutoMLJob.fromMap(map)),
    'Command' => JobArgsPropertiesUnionAsCommandJob(CommandJob.fromMap(map)),
    'Pipeline' => JobArgsPropertiesUnionAsPipelineJob(PipelineJob.fromMap(map)),
    'Spark' => JobArgsPropertiesUnionAsSparkJob(SparkJob.fromMap(map)),
    'Sweep' => JobArgsPropertiesUnionAsSweepJob(SweepJob.fromMap(map)),
    _ => throw FormatException('Unknown JobArgsPropertiesUnion discriminator'),
  };
}

final class const JobArgsPropertiesUnionAsAutoMLJob(final AutoMLJob value)
    extends JobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'AutoML', ...value.toMap()};
}

final class const JobArgsPropertiesUnionAsCommandJob(final CommandJob value)
    extends JobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Command', ...value.toMap()};
}

final class const JobArgsPropertiesUnionAsPipelineJob(final PipelineJob value)
    extends JobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Pipeline', ...value.toMap()};
}

final class const JobArgsPropertiesUnionAsSparkJob(final SparkJob value)
    extends JobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Spark', ...value.toMap()};
}

final class const JobArgsPropertiesUnionAsSweepJob(final SweepJob value)
    extends JobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Sweep', ...value.toMap()};
}
