// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_target_parameters_ecs_task_parameters_overrides_container_override_environment.dart';
import 'pipe_target_parameters_ecs_task_parameters_overrides_container_override_environment_file.dart';
import 'pipe_target_parameters_ecs_task_parameters_overrides_container_override_resource_requirement.dart';

class const PipeTargetParametersEcsTaskParametersOverridesContainerOverride({
  /// List of commands to send to the container that overrides the default command from the Docker image or the task definition. You must also specify a container name.
  final pulumi.Input<List<String>?>? commands,

  /// Number of CPU units reserved for the container, instead of the default value from the task definition. You must also specify a container name.
  final pulumi.Input<int?>? cpu,

  /// List of files containing the environment variables to pass to a container, instead of the value from the container definition. See `environmentFile` Block for details.
  final pulumi.Input<
    List<
      PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironmentFile
    >?
  >?
  environmentFiles,

  /// Environment variables to send to the container. You can add new environment variables, which are added to the container at launch, or you can override the existing environment variables from the Docker image or the task definition. You must also specify a container name. See `target_parameters.ecs_task_parameters.overrides.container_override.environment` Block for details.
  final pulumi.Input<
    List<
      PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironment
    >?
  >?
  environments,

  /// Hard limit (in MiB) of memory to present to the container, instead of the default value from the task definition. If your container attempts to exceed the memory specified here, the container is killed. You must also specify a container name.
  final pulumi.Input<int?>? memory,

  /// Soft limit (in MiB) of memory to reserve for the container, instead of the default value from the task definition. You must also specify a container name.
  final pulumi.Input<int?>? memoryReservation,

  /// Name of the container that receives the override. This parameter is required if any override is specified.
  final pulumi.Input<String?>? name,

  /// Type and amount of a resource to assign to a container, instead of the default value from the task definition. The only supported resource is a GPU. See `target_parameters.ecs_task_parameters.overrides.container_override.resource_requirement` Block for details.
  final pulumi.Input<
    List<
      PipeTargetParametersEcsTaskParametersOverridesContainerOverrideResourceRequirement
    >?
  >?
  resourceRequirements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'cpu': ?cpu,
      'environmentFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironmentFile
            >,
            List<Map<String, dynamic>>
          >(
            environmentFiles,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironmentFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environments':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironment
            >,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': ?memory,
      'memoryReservation': ?memoryReservation,
      'name': ?name,
      'resourceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PipeTargetParametersEcsTaskParametersOverridesContainerOverrideResourceRequirement
            >,
            List<Map<String, dynamic>>
          >(
            resourceRequirements,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersOverridesContainerOverrideResourceRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeInt),
      environmentFiles: pulumi.decodeOptionalInput(
        map['environmentFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironmentFile
              .fromMap,
        ),
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironment
              .fromMap,
        ),
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      memoryReservation: pulumi.decodeOptionalInput(
        map['memoryReservation'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceRequirements: pulumi.decodeOptionalInput(
        map['resourceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersOverridesContainerOverrideResourceRequirement
              .fromMap,
        ),
      ),
    );
  }
}
