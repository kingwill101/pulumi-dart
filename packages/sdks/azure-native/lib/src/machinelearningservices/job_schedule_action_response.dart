import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_mljob_response.dart';
import 'command_job_response.dart';
import 'pipeline_job_response.dart';
import 'spark_job_response.dart';
import 'sweep_job_response.dart';

class const JobScheduleActionResponse({
  /// Expected value is 'CreateJob'.
  required final pulumi.Input<String> actionType,

  /// [Required] Defines Schedule action definition details.
  required final pulumi.Input<dynamic> jobDefinition,
}) {
  /// Typed view of [jobDefinition].
  pulumi.Output<JobScheduleActionResponseJobDefinitionUnion>
  get jobDefinitionValue =>
      pulumi.decodeUnionInput<JobScheduleActionResponseJobDefinitionUnion>(
        jobDefinition,
        JobScheduleActionResponseJobDefinitionUnion.fromValue,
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
sealed class JobScheduleActionResponseJobDefinitionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JobScheduleActionResponseJobDefinitionUnion item => item,
    AutoMLJobResponse item =>
      JobScheduleActionResponseJobDefinitionUnionAsAutoMLJobResponse(item),
    CommandJobResponse item =>
      JobScheduleActionResponseJobDefinitionUnionAsCommandJobResponse(item),
    PipelineJobResponse item =>
      JobScheduleActionResponseJobDefinitionUnionAsPipelineJobResponse(item),
    SparkJobResponse item =>
      JobScheduleActionResponseJobDefinitionUnionAsSparkJobResponse(item),
    SweepJobResponse item =>
      JobScheduleActionResponseJobDefinitionUnionAsSweepJobResponse(item),
    Map map => pulumi.decodeObject(
      map,
      JobScheduleActionResponseJobDefinitionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JobScheduleActionResponseJobDefinitionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'AutoML' => JobScheduleActionResponseJobDefinitionUnionAsAutoMLJobResponse(
      AutoMLJobResponse.fromMap(map),
    ),
    'Command' =>
      JobScheduleActionResponseJobDefinitionUnionAsCommandJobResponse(
        CommandJobResponse.fromMap(map),
      ),
    'Pipeline' =>
      JobScheduleActionResponseJobDefinitionUnionAsPipelineJobResponse(
        PipelineJobResponse.fromMap(map),
      ),
    'Spark' => JobScheduleActionResponseJobDefinitionUnionAsSparkJobResponse(
      SparkJobResponse.fromMap(map),
    ),
    'Sweep' => JobScheduleActionResponseJobDefinitionUnionAsSweepJobResponse(
      SweepJobResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown JobScheduleActionResponseJobDefinitionUnion discriminator',
    ),
  };
}

final class const JobScheduleActionResponseJobDefinitionUnionAsAutoMLJobResponse(
  final AutoMLJobResponse value,
) extends JobScheduleActionResponseJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'AutoML', ...value.toMap()};
}

final class const JobScheduleActionResponseJobDefinitionUnionAsCommandJobResponse(
  final CommandJobResponse value,
) extends JobScheduleActionResponseJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Command', ...value.toMap()};
}

final class const JobScheduleActionResponseJobDefinitionUnionAsPipelineJobResponse(
  final PipelineJobResponse value,
) extends JobScheduleActionResponseJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Pipeline', ...value.toMap()};
}

final class const JobScheduleActionResponseJobDefinitionUnionAsSparkJobResponse(
  final SparkJobResponse value,
) extends JobScheduleActionResponseJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Spark', ...value.toMap()};
}

final class const JobScheduleActionResponseJobDefinitionUnionAsSweepJobResponse(
  final SweepJobResponse value,
) extends JobScheduleActionResponseJobDefinitionUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Sweep', ...value.toMap()};
}
