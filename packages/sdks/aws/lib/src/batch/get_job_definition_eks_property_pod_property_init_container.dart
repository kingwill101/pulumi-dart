// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_eks_property_pod_property_init_container_env.dart';
import 'get_job_definition_eks_property_pod_property_init_container_resource.dart';
import 'get_job_definition_eks_property_pod_property_init_container_security_context.dart';
import 'get_job_definition_eks_property_pod_property_init_container_volume_mount.dart';

class const GetJobDefinitionEksPropertyPodPropertyInitContainer({
  /// Array of arguments to the entrypoint.
  required final pulumi.Input<List<String>> args,

  /// Command that's passed to the container.
  required final pulumi.Input<List<String>> commands,

  /// Environment variables to pass to a container. See `env` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyInitContainerEnv>
  >
  envs,

  /// Image used to start a container.
  required final pulumi.Input<String> image,

  /// Image pull policy for the container.
  required final pulumi.Input<String> imagePullPolicy,

  /// Name of the job definition to register. It can be up to 128 letters long. It can contain uppercase and lowercase letters, numbers, hyphens (-), and underscores (_).
  required final pulumi.Input<String> name,

  /// Type and amount of resources to assign to a container. See `resources` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyInitContainerResource>
  >
  resources,

  /// Security context for a job. See `securityContext` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyInitContainerSecurityContext>
  >
  securityContexts,

  /// Volume mounts for the container. See `volumeMounts` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyInitContainerVolumeMount>
  >
  volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'commands': commands,
      'envs':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyInitContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyInitContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'imagePullPolicy': imagePullPolicy,
      'name': name,
      'resources':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyInitContainerResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyInitContainerResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityContexts':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionEksPropertyPodPropertyInitContainerSecurityContext
            >,
            List<Map<String, dynamic>>
          >(
            securityContexts,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyInitContainerSecurityContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionEksPropertyPodPropertyInitContainerVolumeMount
            >,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyInitContainerVolumeMount,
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
      envs: pulumi.decodeInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyInitContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imagePullPolicy: pulumi.decodeInput(
        map['imagePullPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyInitContainerResource.fromMap,
        ),
      ),
      securityContexts: pulumi.decodeInput(
        map['securityContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyInitContainerSecurityContext
              .fromMap,
        ),
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyInitContainerVolumeMount
              .fromMap,
        ),
      ),
    );
  }
}
