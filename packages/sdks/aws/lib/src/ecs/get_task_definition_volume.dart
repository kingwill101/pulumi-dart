// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_definition_volume_docker_volume_configuration.dart';
import 'get_task_definition_volume_efs_volume_configuration.dart';
import 'get_task_definition_volume_fsx_windows_file_server_volume_configuration.dart';
import 'get_task_definition_volume_s3files_volume_configuration.dart';

class const GetTaskDefinitionVolume({
  /// Whether the volume is configured at launch time.
  required final pulumi.Input<bool> configureAtLaunch,

  /// Configuration block for a Docker volume. See `dockerVolumeConfiguration` Block for details.
  required final pulumi.Input<
    List<GetTaskDefinitionVolumeDockerVolumeConfiguration>
  >
  dockerVolumeConfigurations,

  /// Configuration block for an EFS volume. See `efsVolumeConfiguration` Block for details.
  required final pulumi.Input<
    List<GetTaskDefinitionVolumeEfsVolumeConfiguration>
  >
  efsVolumeConfigurations,

  /// Configuration block for an FSx for Windows File Server volume. See `fsxWindowsFileServerVolumeConfiguration` Block for details.
  required final pulumi.Input<
    List<GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration>
  >
  fsxWindowsFileServerVolumeConfigurations,

  /// Path on the host container instance that is presented to the container.
  required final pulumi.Input<String> hostPath,

  /// Name of the volume.
  required final pulumi.Input<String> name,

  /// Configuration block for an S3 Files volume. See `s3filesVolumeConfiguration` Block for details.
  required final pulumi.Input<
    List<GetTaskDefinitionVolumeS3filesVolumeConfiguration>
  >
  s3filesVolumeConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configureAtLaunch': configureAtLaunch,
      'dockerVolumeConfigurations':
          pulumi.Input.mapInputValue<
            List<GetTaskDefinitionVolumeDockerVolumeConfiguration>,
            List<Map<String, dynamic>>
          >(
            dockerVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskDefinitionVolumeDockerVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'efsVolumeConfigurations':
          pulumi.Input.mapInputValue<
            List<GetTaskDefinitionVolumeEfsVolumeConfiguration>,
            List<Map<String, dynamic>>
          >(
            efsVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskDefinitionVolumeEfsVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fsxWindowsFileServerVolumeConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            fsxWindowsFileServerVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostPath': hostPath,
      'name': name,
      's3filesVolumeConfigurations':
          pulumi.Input.mapInputValue<
            List<GetTaskDefinitionVolumeS3filesVolumeConfiguration>,
            List<Map<String, dynamic>>
          >(
            s3filesVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskDefinitionVolumeS3filesVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configureAtLaunch: pulumi.decodeInput(
        map['configureAtLaunch'],
        pulumi.decodeBool,
      ),
      dockerVolumeConfigurations: pulumi.decodeInput(
        map['dockerVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionVolumeDockerVolumeConfiguration.fromMap,
        ),
      ),
      efsVolumeConfigurations: pulumi.decodeInput(
        map['efsVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionVolumeEfsVolumeConfiguration.fromMap,
        ),
      ),
      fsxWindowsFileServerVolumeConfigurations: pulumi.decodeInput(
        map['fsxWindowsFileServerVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration
              .fromMap,
        ),
      ),
      hostPath: pulumi.decodeInput(map['hostPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      s3filesVolumeConfigurations: pulumi.decodeInput(
        map['s3filesVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionVolumeS3filesVolumeConfiguration.fromMap,
        ),
      ),
    );
  }
}
