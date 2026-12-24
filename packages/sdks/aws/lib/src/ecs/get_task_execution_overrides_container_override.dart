// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_execution_overrides_container_override_environment.dart';
import 'get_task_execution_overrides_container_override_resource_requirement.dart';

class const GetTaskExecutionOverridesContainerOverride({
  /// Command to send to the container that overrides the default command from the Docker image or the task definition.
  final pulumi.Input<List<String>?>? commands,

  /// Number of CPU units reserved for the container, instead of the default value from the task definition.
  final pulumi.Input<int?>? cpu,

  /// Environment variables to send to the container. You can add new environment variables, which are added to the container at launch, or you can override the existing environment variables from the Docker image or the task definition. See below.
  final pulumi.Input<
    List<GetTaskExecutionOverridesContainerOverrideEnvironment>?
  >?
  environments,

  /// Hard limit (in MiB) of memory to present to the container, instead of the default value from the task definition. If your container attempts to exceed the memory specified here, the container is killed.
  final pulumi.Input<int?>? memory,

  /// Soft limit (in MiB) of memory to reserve for the container, instead of the default value from the task definition.
  final pulumi.Input<int?>? memoryReservation,

  /// Name of the container that receives the override. This parameter is required if any override is specified.
  required final pulumi.Input<String> name,

  /// Type and amount of a resource to assign to a container, instead of the default value from the task definition. The only supported resource is a GPU. See below.
  final pulumi.Input<
    List<GetTaskExecutionOverridesContainerOverrideResourceRequirement>?
  >?
  resourceRequirements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'cpu': ?cpu,
      'environments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTaskExecutionOverridesContainerOverrideEnvironment>,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskExecutionOverridesContainerOverrideEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': ?memory,
      'memoryReservation': ?memoryReservation,
      'name': name,
      'resourceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTaskExecutionOverridesContainerOverrideResourceRequirement>,
            List<Map<String, dynamic>>
          >(
            resourceRequirements,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskExecutionOverridesContainerOverrideResourceRequirement,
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
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionOverridesContainerOverrideEnvironment.fromMap,
        ),
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      memoryReservation: pulumi.decodeOptionalInput(
        map['memoryReservation'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceRequirements: pulumi.decodeOptionalInput(
        map['resourceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionOverridesContainerOverrideResourceRequirement.fromMap,
        ),
      ),
    );
  }
}
