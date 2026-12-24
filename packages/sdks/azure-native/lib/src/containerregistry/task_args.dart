import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_properties.dart';
import 'credentials.dart';
import 'docker_build_step.dart';
import 'encoded_task_step.dart';
import 'file_task_step.dart';
import 'identity_properties.dart';
import 'platform_properties.dart';
import 'trigger_properties.dart';

/// {@template pulumi_containerregistry_task_args_doc}
/// The set of arguments for Task.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_task_args_doc}
class TaskArgs {
  /// The machine configuration of the run agent.
  final pulumi.Input<AgentProperties?>? agentConfiguration;

  /// The dedicated agent pool for the task.
  final pulumi.Input<String?>? agentPoolName;

  /// The properties that describes a set of credentials that will be used when this run is invoked.
  final pulumi.Input<Credentials?>? credentials;

  /// Identity for the resource.
  final pulumi.Input<IdentityProperties?>? identity;

  /// The value of this property indicates whether the task resource is system task or not.
  final pulumi.Input<bool?>? isSystemTask;

  /// The location of the resource. This cannot be changed after the resource is created.
  final pulumi.Input<String?>? location;

  /// The template that describes the repository and tag information for run log artifact.
  final pulumi.Input<String?>? logTemplate;

  /// The platform properties against which the run has to happen.
  final pulumi.Input<PlatformProperties?>? platform;

  /// The name of the container registry.
  final pulumi.Input<String> registryName;

  /// The name of the resource group to which the container registry belongs.
  final pulumi.Input<String> resourceGroupName;

  /// The current status of task.
  final pulumi.Input<dynamic>? status;

  /// The properties of a task step.
  final pulumi.Input<dynamic>? step;

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The name of the container registry task.
  final pulumi.Input<String?>? taskName;

  /// Run timeout in seconds.
  final pulumi.Input<int?>? timeout;

  /// The properties that describe all triggers for the task.
  final pulumi.Input<TriggerProperties?>? trigger;

  /// Creates a new [TaskArgs].
  /// [agentConfiguration] The machine configuration of the run agent.
  /// [agentPoolName] The dedicated agent pool for the task.
  /// [credentials] The properties that describes a set of credentials that will be used when this run is invoked.
  /// [identity] Identity for the resource.
  /// [isSystemTask] The value of this property indicates whether the task resource is system task or not.
  /// [location] The location of the resource. This cannot be changed after the resource is created.
  /// [logTemplate] The template that describes the repository and tag information for run log artifact.
  /// [platform] The platform properties against which the run has to happen.
  /// [registryName] The name of the container registry.
  /// [resourceGroupName] The name of the resource group to which the container registry belongs.
  /// [status] The current status of task.
  /// [step] The properties of a task step.
  /// [tags] The tags of the resource.
  /// [taskName] The name of the container registry task.
  /// [timeout] Run timeout in seconds.
  /// [trigger] The properties that describe all triggers for the task.
  new({
    this.agentConfiguration,
    this.agentPoolName,
    this.credentials,
    this.identity,
    pulumi.Input<bool?>? isSystemTask,
    this.location,
    this.logTemplate,
    this.platform,
    required this.registryName,
    required this.resourceGroupName,
    this.status,
    this.step,
    this.tags,
    this.taskName,
    pulumi.Input<int?>? timeout,
    this.trigger,
  }) : isSystemTask = isSystemTask ?? pulumi.Input.fromValue(false),
       timeout = timeout ?? pulumi.Input.fromValue(3600);

  /// Typed view of [step].
  pulumi.Output<TaskArgsStepUnion?>? get stepValue => switch (step) {
    null => null,
    final input => pulumi.decodeUnionInput<TaskArgsStepUnion?>(
      input,
      (value) => value == null ? null : TaskArgsStepUnion.fromValue(value),
    ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentProperties,
            Map<String, dynamic>
          >(agentConfiguration, (value) => value.toMap()),
      'agentPoolName': ?agentPoolName,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            Credentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'isSystemTask': ?isSystemTask,
      'location': ?location,
      'logTemplate': ?logTemplate,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            PlatformProperties,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'step': ?step,
      'tags': ?tags,
      'taskName': ?taskName,
      'timeout': ?timeout,
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerProperties,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentConfiguration: pulumi.decodeOptionalObjectInput(
        map['agentConfiguration'],
        AgentProperties.fromMap,
      ),
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        Credentials.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      isSystemTask: pulumi.decodeOptionalInput(
        map['isSystemTask'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logTemplate: pulumi.decodeOptionalInput(
        map['logTemplate'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        PlatformProperties.fromMap,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      step: pulumi.decodeOptionalInput(map['step'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskName: pulumi.decodeOptionalInput(
        map['taskName'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        TriggerProperties.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class TaskArgsStepUnion implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TaskArgsStepUnion item => item,
    DockerBuildStep item => TaskArgsStepUnionAsDockerBuildStep(item),
    EncodedTaskStep item => TaskArgsStepUnionAsEncodedTaskStep(item),
    FileTaskStep item => TaskArgsStepUnionAsFileTaskStep(item),
    Map map => pulumi.decodeObject(map, TaskArgsStepUnion.fromMap),
    _ => throw FormatException('Invalid TaskArgsStepUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Docker' => TaskArgsStepUnionAsDockerBuildStep(
      DockerBuildStep.fromMap(map),
    ),
    'EncodedTask' => TaskArgsStepUnionAsEncodedTaskStep(
      EncodedTaskStep.fromMap(map),
    ),
    'FileTask' => TaskArgsStepUnionAsFileTaskStep(FileTaskStep.fromMap(map)),
    _ => throw FormatException('Unknown TaskArgsStepUnion discriminator'),
  };
}

final class const TaskArgsStepUnionAsDockerBuildStep(
  final DockerBuildStep value,
) extends TaskArgsStepUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Docker', ...value.toMap()};
}

final class const TaskArgsStepUnionAsEncodedTaskStep(
  final EncodedTaskStep value,
) extends TaskArgsStepUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EncodedTask', ...value.toMap()};
}

final class const TaskArgsStepUnionAsFileTaskStep(final FileTaskStep value)
    extends TaskArgsStepUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileTask', ...value.toMap()};
}
