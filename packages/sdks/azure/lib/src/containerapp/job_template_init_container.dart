// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_init_container_env.dart';
import 'job_template_init_container_volume_mount.dart';

class const JobTemplateInitContainer({
  /// A list of extra arguments to pass to the container.
  final pulumi.Input<List<String>?>? args,

  /// A command to pass to the container to override the default. This is provided as a list of command line elements without spaces.
  final pulumi.Input<List<String>?>? commands,

  /// The amount of vCPU to allocate to the container.
  ///
  /// &gt; **Note:** When using a Consumption plan, the `cpu` and `memory` properties must add up to one of the combinations found in the Microsoft provided documentation, for more information see [vCPU and memory allocation requirements](https://learn.microsoft.com/azure/container-apps/containers#allocations)
  final pulumi.Input<double?>? cpu,

  /// One or more `env` blocks as detailed below.
  final pulumi.Input<List<JobTemplateInitContainerEnv>?>? envs,

  /// The amount of ephemeral storage available to the Container App.
  ///
  /// &gt; **Note:** `ephemeralStorage` is currently in preview and not configurable at this time.
  final pulumi.Input<String?>? ephemeralStorage,

  /// The image to use to create the container.
  required final pulumi.Input<String> image,

  /// The amount of memory to allocate to the container.
  ///
  /// &gt; **Note:** When using a Consumption plan, the `cpu` and `memory` properties must add up to one of the combinations found in the Microsoft provided documentation, for more information see [vCPU and memory allocation requirements](https://learn.microsoft.com/azure/container-apps/containers#allocations)
  final pulumi.Input<String?>? memory,

  /// The name of the container.
  required final pulumi.Input<String> name,

  /// A `volumeMounts` block as detailed below.
  final pulumi.Input<List<JobTemplateInitContainerVolumeMount>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'cpu': ?cpu,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateInitContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateInitContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralStorage': ?ephemeralStorage,
      'image': image,
      'memory': ?memory,
      'name': name,
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateInitContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateInitContainerVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) =>
            pulumi.decodeObjectList(value, JobTemplateInitContainerEnv.fromMap),
      ),
      ephemeralStorage: pulumi.decodeOptionalInput(
        map['ephemeralStorage'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateInitContainerVolumeMount.fromMap,
        ),
      ),
    );
  }
}
