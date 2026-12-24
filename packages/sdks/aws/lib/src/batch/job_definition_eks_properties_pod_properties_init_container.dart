// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_definition_eks_properties_pod_properties_init_container_env.dart';
import 'job_definition_eks_properties_pod_properties_init_container_resources.dart';
import 'job_definition_eks_properties_pod_properties_init_container_security_context.dart';
import 'job_definition_eks_properties_pod_properties_init_container_volume_mount.dart';

class const JobDefinitionEksPropertiesPodPropertiesInitContainer({
  /// Array of arguments to the entrypoint. If this isn't specified, the CMD of the container image is used. This corresponds to the args member in the Entrypoint portion of the Pod in Kubernetes. Environment variable references are expanded using the container's environment.
  final pulumi.Input<List<String>?>? args,

  /// Entrypoint for the container. This isn't run within a shell. If this isn't specified, the ENTRYPOINT of the container image is used. Environment variable references are expanded using the container's environment.
  final pulumi.Input<List<String>?>? commands,

  /// Environment variables to pass to a container. See `env` below.
  final pulumi.Input<
    List<JobDefinitionEksPropertiesPodPropertiesInitContainerEnv>?
  >?
  envs,

  /// Docker image used to start the container.
  required final pulumi.Input<String> image,

  /// Image pull policy for the container. Supported values are `Always`, `IfNotPresent`, and `Never`.
  final pulumi.Input<String?>? imagePullPolicy,

  /// Name of the container. If the name isn't specified, the default name "Default" is used. Each container in a pod must have a unique name.
  final pulumi.Input<String?>? name,

  /// Type and amount of resources to assign to a container. See `resources` below.
  final pulumi.Input<
    JobDefinitionEksPropertiesPodPropertiesInitContainerResources?
  >?
  resources,

  /// Security context for a job. See `securityContext` below.
  final pulumi.Input<
    JobDefinitionEksPropertiesPodPropertiesInitContainerSecurityContext?
  >?
  securityContext,

  /// Volume mounts for the container. See `volumeMounts` below.
  final pulumi.Input<
    List<JobDefinitionEksPropertiesPodPropertiesInitContainerVolumeMount>?
  >?
  volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobDefinitionEksPropertiesPodPropertiesInitContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  JobDefinitionEksPropertiesPodPropertiesInitContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'imagePullPolicy': ?imagePullPolicy,
      'name': ?name,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionEksPropertiesPodPropertiesInitContainerResources,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'securityContext':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionEksPropertiesPodPropertiesInitContainerSecurityContext,
            Map<String, dynamic>
          >(securityContext, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              JobDefinitionEksPropertiesPodPropertiesInitContainerVolumeMount
            >,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  JobDefinitionEksPropertiesPodPropertiesInitContainerVolumeMount,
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
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          JobDefinitionEksPropertiesPodPropertiesInitContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imagePullPolicy: pulumi.decodeOptionalInput(
        map['imagePullPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        JobDefinitionEksPropertiesPodPropertiesInitContainerResources.fromMap,
      ),
      securityContext: pulumi.decodeOptionalObjectInput(
        map['securityContext'],
        JobDefinitionEksPropertiesPodPropertiesInitContainerSecurityContext
            .fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          JobDefinitionEksPropertiesPodPropertiesInitContainerVolumeMount
              .fromMap,
        ),
      ),
    );
  }
}
