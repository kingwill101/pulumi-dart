// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_volume_docker_volume_configuration.dart';
import 'task_definition_volume_efs_volume_configuration.dart';
import 'task_definition_volume_fsx_windows_file_server_volume_configuration.dart';
import 'task_definition_volume_s3files_volume_configuration.dart';

class const TaskDefinitionVolume({
  /// Whether the volume should be configured at launch time. This is used to create Amazon EBS volumes for standalone tasks or tasks created as part of a service. Each task definition revision may only have one volume configured at launch in the volume configuration.
  final pulumi.Input<bool?>? configureAtLaunch,

  /// Configuration block to configure a docker volume. Detailed below.
  final pulumi.Input<TaskDefinitionVolumeDockerVolumeConfiguration?>?
  dockerVolumeConfiguration,

  /// Configuration block for an EFS volume. Detailed below.
  final pulumi.Input<TaskDefinitionVolumeEfsVolumeConfiguration?>?
  efsVolumeConfiguration,

  /// Configuration block for an FSx Windows File Server volume. Detailed below.
  final pulumi.Input<
    TaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration?
  >?
  fsxWindowsFileServerVolumeConfiguration,

  /// Path on the host container instance that is presented to the container. If not set, ECS will create a nonpersistent data volume that starts empty and is deleted after the task has finished.
  final pulumi.Input<String?>? hostPath,

  /// Name of the volume. This name is referenced in the `sourceVolume` parameter of container definition in the `mountPoints` section.
  required final pulumi.Input<String> name,

  /// Configuration block for an S3 Files volume. Detailed below.
  final pulumi.Input<TaskDefinitionVolumeS3filesVolumeConfiguration?>?
  s3filesVolumeConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configureAtLaunch': ?configureAtLaunch,
      'dockerVolumeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionVolumeDockerVolumeConfiguration,
            Map<String, dynamic>
          >(dockerVolumeConfiguration, (value) => value.toMap()),
      'efsVolumeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionVolumeEfsVolumeConfiguration,
            Map<String, dynamic>
          >(efsVolumeConfiguration, (value) => value.toMap()),
      'fsxWindowsFileServerVolumeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration,
            Map<String, dynamic>
          >(fsxWindowsFileServerVolumeConfiguration, (value) => value.toMap()),
      'hostPath': ?hostPath,
      'name': name,
      's3filesVolumeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionVolumeS3filesVolumeConfiguration,
            Map<String, dynamic>
          >(s3filesVolumeConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configureAtLaunch: pulumi.decodeOptionalInput(
        map['configureAtLaunch'],
        pulumi.decodeBool,
      ),
      dockerVolumeConfiguration: pulumi.decodeOptionalObjectInput(
        map['dockerVolumeConfiguration'],
        TaskDefinitionVolumeDockerVolumeConfiguration.fromMap,
      ),
      efsVolumeConfiguration: pulumi.decodeOptionalObjectInput(
        map['efsVolumeConfiguration'],
        TaskDefinitionVolumeEfsVolumeConfiguration.fromMap,
      ),
      fsxWindowsFileServerVolumeConfiguration: pulumi.decodeOptionalObjectInput(
        map['fsxWindowsFileServerVolumeConfiguration'],
        TaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration.fromMap,
      ),
      hostPath: pulumi.decodeOptionalInput(
        map['hostPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      s3filesVolumeConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3filesVolumeConfiguration'],
        TaskDefinitionVolumeS3filesVolumeConfiguration.fromMap,
      ),
    );
  }
}
