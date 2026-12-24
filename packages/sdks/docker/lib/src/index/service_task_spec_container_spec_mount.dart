// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_task_spec_container_spec_mount_bind_options.dart';
import 'service_task_spec_container_spec_mount_tmpfs_options.dart';
import 'service_task_spec_container_spec_mount_volume_options.dart';

class const ServiceTaskSpecContainerSpecMount({
  /// Optional configuration for the bind type
  final pulumi.Input<ServiceTaskSpecContainerSpecMountBindOptions?>?
  bindOptions,

  /// Whether the mount should be read-only
  final pulumi.Input<bool?>? readOnly,

  /// Mount source (e.g. a volume name, a host path)
  final pulumi.Input<String?>? source,

  /// Container path
  required final pulumi.Input<String> target,

  /// Optional configuration for the tmpfs type
  final pulumi.Input<ServiceTaskSpecContainerSpecMountTmpfsOptions?>?
  tmpfsOptions,

  /// The mount type
  required final pulumi.Input<String> type,

  /// Optional configuration for the volume type
  final pulumi.Input<ServiceTaskSpecContainerSpecMountVolumeOptions?>?
  volumeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecMountBindOptions,
            Map<String, dynamic>
          >(bindOptions, (value) => value.toMap()),
      'readOnly': ?readOnly,
      'source': ?source,
      'target': target,
      'tmpfsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecMountTmpfsOptions,
            Map<String, dynamic>
          >(tmpfsOptions, (value) => value.toMap()),
      'type': type,
      'volumeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecMountVolumeOptions,
            Map<String, dynamic>
          >(volumeOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindOptions: pulumi.decodeOptionalObjectInput(
        map['bindOptions'],
        ServiceTaskSpecContainerSpecMountBindOptions.fromMap,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      tmpfsOptions: pulumi.decodeOptionalObjectInput(
        map['tmpfsOptions'],
        ServiceTaskSpecContainerSpecMountTmpfsOptions.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      volumeOptions: pulumi.decodeOptionalObjectInput(
        map['volumeOptions'],
        ServiceTaskSpecContainerSpecMountVolumeOptions.fromMap,
      ),
    );
  }
}
