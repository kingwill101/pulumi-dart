// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_init_container_env.dart';
import 'get_app_template_init_container_volume_mount.dart';

class const GetAppTemplateInitContainer({
  /// A list of extra arguments passed to the container.
  required final pulumi.Input<List<String>> args,

  /// A command passed to the container to override the default. This is provided as a list of command line elements without spaces.
  required final pulumi.Input<List<String>> commands,

  /// The amount of vCPU allocated to the container.
  required final pulumi.Input<double> cpu,

  /// One or more `env` blocks as detailed below.
  required final pulumi.Input<List<GetAppTemplateInitContainerEnv>> envs,

  /// The amount of ephemeral storage available to the Container App.
  required final pulumi.Input<String> ephemeralStorage,

  /// The image to use to create the container.
  required final pulumi.Input<String> image,

  /// The amount of memory allocated to the container.
  required final pulumi.Input<String> memory,

  /// The name of the Container App.
  required final pulumi.Input<String> name,

  /// A `volumeMounts` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateInitContainerVolumeMount>>
  volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'commands': commands,
      'cpu': cpu,
      'envs':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateInitContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateInitContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralStorage': ephemeralStorage,
      'image': image,
      'memory': memory,
      'name': name,
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateInitContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateInitContainerVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      envs: pulumi.decodeInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateInitContainerEnv.fromMap,
        ),
      ),
      ephemeralStorage: pulumi.decodeInput(
        map['ephemeralStorage'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateInitContainerVolumeMount.fromMap,
        ),
      ),
    );
  }
}
