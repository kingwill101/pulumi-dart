import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_mljob.dart';
import 'command_job.dart';
import 'pipeline_job.dart';
import 'spark_job.dart';
import 'sweep_job.dart';

class const JobScheduleAction({
  /// Expected value is 'CreateJob'.
  required final pulumi.Input<String> actionType,

  /// [Required] Defines Schedule action definition details.
  required final pulumi.Input<dynamic> jobDefinition,
}) {
  /// Typed view of [jobDefinition].
  pulumi.Output<JobScheduleActionJobDefinitionUnion> get jobDefinitionValue =>
      pulumi.decodeUnionInput<JobScheduleActionJobDefinitionUnion>(
        jobDefinition,
        JobScheduleActionJobDefinitionUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'jobDefinition': jobDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      jobDefinition: pulumi.decodeInput(map['jobDefinition'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'jobType' wire property.
sealed class JobScheduleActionJobDefinitionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JobScheduleActionJobDefinitionUnion item => item,
    AutoMLJob item => JobScheduleActionJobDefinitionUnionAsAutoMLJob(item),
    CommandJob item => JobScheduleActionJobDefinitionUnionAsCommandJob(item),
    PipelineJob item => JobScheduleActionJobDefinitionUnionAsPipelineJob(item),
    SparkJob item => JobScheduleActionJobDefinitionUnionAsSparkJob(item),
    SweepJob item => JobScheduleActionJobDefinitionUnionAsSweepJob(item),
    Map map => pulumi.decodeObject(
      map,
      JobScheduleActionJobDefinitionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JobScheduleActionJobDefinitionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'AutoML' => JobScheduleActionJobDefinitionUnionAsAutoMLJob(
      AutoMLJob.fromMap(map),
    ),
    'Command' => JobScheduleActionJobDefinitionUnionAsCommandJob(
      CommandJob.fromMap(map),
    ),
    'Pipeline' => JobScheduleActionJobDefinitionUnionAsPipelineJob(
      PipelineJob.fromMap(map),
    ),
    'Spark' => JobScheduleActionJobDefinitionUnionAsSparkJob(
      SparkJob.fromMap(map),
    ),
    'Sweep' => JobScheduleActionJobDefinitionUnionAsSweepJob(
      SweepJob.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown JobScheduleActionJobDefinitionUnion discriminator',
    ),
  };
}

final class const JobScheduleActionJobDefinitionUnionAsAutoMLJob(
  final AutoMLJob value,
) extends JobScheduleActionJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'AutoML', ...value.toMap()};
}

final class const JobScheduleActionJobDefinitionUnionAsCommandJob(
  final CommandJob value,
) extends JobScheduleActionJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Command', ...value.toMap()};
}

final class const JobScheduleActionJobDefinitionUnionAsPipelineJob(
  final PipelineJob value,
) extends JobScheduleActionJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Pipeline', ...value.toMap()};
}

final class const JobScheduleActionJobDefinitionUnionAsSparkJob(
  final SparkJob value,
) extends JobScheduleActionJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Spark', ...value.toMap()};
}

final class const JobScheduleActionJobDefinitionUnionAsSweepJob(
  final SweepJob value,
) extends JobScheduleActionJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Sweep', ...value.toMap()};
}
