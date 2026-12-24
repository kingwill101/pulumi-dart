import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_build_request.dart';
import 'encoded_task_run_request.dart';
import 'file_task_run_request.dart';
import 'identity_properties.dart';
import 'task_run_request.dart';

/// {@template pulumi_containerregistry_task_run_args_doc}
/// The set of arguments for TaskRun.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_task_run_args_doc}
class const TaskRunArgs({
  /// How the run should be forced to rerun even if the run request configuration has not changed
  final pulumi.Input<String?>? forceUpdateTag,

  /// Identity for the resource.
  final pulumi.Input<IdentityProperties?>? identity,

  /// The location of the resource
  final pulumi.Input<String?>? location,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The request (parameters) for the run
  final pulumi.Input<dynamic>? runRequest,

  /// The name of the task run.
  final pulumi.Input<String?>? taskRunName,
}) {
  /// Typed view of [runRequest].
  pulumi.Output<TaskRunArgsRunRequestUnion?>? get runRequestValue =>
      switch (runRequest) {
        null => null,
        final input => pulumi.decodeUnionInput<TaskRunArgsRunRequestUnion?>(
          input,
          (value) => value == null
              ? null
              : TaskRunArgsRunRequestUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceUpdateTag': ?forceUpdateTag,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'runRequest': ?runRequest,
      'taskRunName': ?taskRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runRequest: pulumi.decodeOptionalInput(
        map['runRequest'],
        (value) => value,
      ),
      taskRunName: pulumi.decodeOptionalInput(
        map['taskRunName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class TaskRunArgsRunRequestUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TaskRunArgsRunRequestUnion item => item,
    DockerBuildRequest item => TaskRunArgsRunRequestUnionAsDockerBuildRequest(
      item,
    ),
    EncodedTaskRunRequest item =>
      TaskRunArgsRunRequestUnionAsEncodedTaskRunRequest(item),
    FileTaskRunRequest item => TaskRunArgsRunRequestUnionAsFileTaskRunRequest(
      item,
    ),
    TaskRunRequest item => TaskRunArgsRunRequestUnionAsTaskRunRequest(item),
    Map map => pulumi.decodeObject(map, TaskRunArgsRunRequestUnion.fromMap),
    _ => throw FormatException('Invalid TaskRunArgsRunRequestUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'DockerBuildRequest' => TaskRunArgsRunRequestUnionAsDockerBuildRequest(
      DockerBuildRequest.fromMap(map),
    ),
    'EncodedTaskRunRequest' =>
      TaskRunArgsRunRequestUnionAsEncodedTaskRunRequest(
        EncodedTaskRunRequest.fromMap(map),
      ),
    'FileTaskRunRequest' => TaskRunArgsRunRequestUnionAsFileTaskRunRequest(
      FileTaskRunRequest.fromMap(map),
    ),
    'TaskRunRequest' => TaskRunArgsRunRequestUnionAsTaskRunRequest(
      TaskRunRequest.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown TaskRunArgsRunRequestUnion discriminator',
    ),
  };
}

final class const TaskRunArgsRunRequestUnionAsDockerBuildRequest(
  final DockerBuildRequest value,
) extends TaskRunArgsRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DockerBuildRequest',
    ...value.toMap(),
  };
}

final class const TaskRunArgsRunRequestUnionAsEncodedTaskRunRequest(
  final EncodedTaskRunRequest value,
) extends TaskRunArgsRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'EncodedTaskRunRequest',
    ...value.toMap(),
  };
}

final class const TaskRunArgsRunRequestUnionAsFileTaskRunRequest(
  final FileTaskRunRequest value,
) extends TaskRunArgsRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileTaskRunRequest',
    ...value.toMap(),
  };
}

final class const TaskRunArgsRunRequestUnionAsTaskRunRequest(
  final TaskRunRequest value,
) extends TaskRunArgsRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TaskRunRequest', ...value.toMap()};
}
