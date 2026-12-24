// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_state.dart';
import 'container_user.dart';
import 'resource_requirements.dart';
import 'resource_status.dart';
import 'volume_mount_status.dart';

/// ContainerStatus contains details for the current status of this container.
class const ContainerStatus({
  /// AllocatedResources represents the compute resources allocated for this container by the node. Kubelet sets this value to Container.Resources.Requests upon successful pod admission and after successfully admitting desired pod resize.
  final pulumi.Input<Map<String, String>?>? allocatedResources,

  /// AllocatedResourcesStatus represents the status of various resources allocated for this Pod.
  final pulumi.Input<List<ResourceStatus>?>? allocatedResourcesStatus,

  /// ContainerID is the ID of the container in the format '&lt;type&gt;://&lt;container_id&gt;'. Where type is a container runtime identifier, returned from Version call of CRI API (for example "containerd").
  final pulumi.Input<String?>? containerID,

  /// Image is the name of container image that the container is running. The container image may not match the image used in the PodSpec, as it may have been resolved by the runtime. More info: https://kubernetes.io/docs/concepts/containers/images.
  required final pulumi.Input<String> image,

  /// ImageID is the image ID of the container's image. The image ID may not match the image ID of the image used in the PodSpec, as it may have been resolved by the runtime.
  required final pulumi.Input<String> imageID,

  /// LastTerminationState holds the last termination state of the container to help debug container crashes and restarts. This field is not populated if the container is still running and RestartCount is 0.
  final pulumi.Input<ContainerState?>? lastState,

  /// Name is a DNS_LABEL representing the unique name of the container. Each container in a pod must have a unique name across all container types. Cannot be updated.
  required final pulumi.Input<String> name,

  /// Ready specifies whether the container is currently passing its readiness check. The value will change as readiness probes keep executing. If no readiness probes are specified, this field defaults to true once the container is fully started (see Started field).
  ///
  /// The value is typically used to determine whether a container is ready to accept traffic.
  required final pulumi.Input<bool> ready,

  /// Resources represents the compute resource requests and limits that have been successfully enacted on the running container after it has been started or has been successfully resized.
  final pulumi.Input<ResourceRequirements?>? resources,

  /// RestartCount holds the number of times the container has been restarted. Kubelet makes an effort to always increment the value, but there are cases when the state may be lost due to node restarts and then the value may be reset to 0. The value is never negative.
  required final pulumi.Input<int> restartCount,

  /// Started indicates whether the container has finished its postStart lifecycle hook and passed its startup probe. Initialized as false, becomes true after startupProbe is considered successful. Resets to false when the container is restarted, or if kubelet loses state temporarily. In both cases, startup probes will run again. Is always true when no startupProbe is defined and container is running and has passed the postStart lifecycle hook. The null value must be treated the same as false.
  final pulumi.Input<bool?>? started,

  /// State holds details about the container's current condition.
  final pulumi.Input<ContainerState?>? state,

  /// StopSignal reports the effective stop signal for this container
  final pulumi.Input<String?>? stopSignal,

  /// User represents user identity information initially attached to the first process of the container
  final pulumi.Input<ContainerUser?>? user,

  /// Status of volume mounts.
  final pulumi.Input<List<VolumeMountStatus>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedResources': ?allocatedResources,
      'allocatedResourcesStatus':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceStatus>,
            List<Map<String, dynamic>>
          >(
            allocatedResourcesStatus,
            (value) =>
                pulumi.Input.encodeList<ResourceStatus, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'containerID': ?containerID,
      'image': image,
      'imageID': imageID,
      'lastState':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerState,
            Map<String, dynamic>
          >(lastState, (value) => value.toMap()),
      'name': name,
      'ready': ready,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'restartCount': restartCount,
      'started': ?started,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerState,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'stopSignal': ?stopSignal,
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMountStatus>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeMountStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedResources: pulumi.decodeOptionalInput(
        map['allocatedResources'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      allocatedResourcesStatus: pulumi.decodeOptionalInput(
        map['allocatedResourcesStatus'],
        (value) => pulumi.decodeObjectList(value, ResourceStatus.fromMap),
      ),
      containerID: pulumi.decodeOptionalInput(
        map['containerID'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imageID: pulumi.decodeInput(map['imageID'], pulumi.decodeString),
      lastState: pulumi.decodeOptionalObjectInput(
        map['lastState'],
        ContainerState.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ready: pulumi.decodeInput(map['ready'], pulumi.decodeBool),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        ResourceRequirements.fromMap,
      ),
      restartCount: pulumi.decodeInput(map['restartCount'], pulumi.decodeInt),
      started: pulumi.decodeOptionalInput(map['started'], pulumi.decodeBool),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        ContainerState.fromMap,
      ),
      stopSignal: pulumi.decodeOptionalInput(
        map['stopSignal'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        ContainerUser.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMountStatus.fromMap),
      ),
    );
  }
}
