// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_task_spec_container_spec_mount_volume_options_label.dart';

class const ServiceTaskSpecContainerSpecMountVolumeOptions({
  /// Name of the driver to use to create the volume
  final pulumi.Input<String?>? driverName,

  /// key/value map of driver specific options
  final pulumi.Input<Map<String, String>?>? driverOptions,

  /// User-defined key/value metadata
  final pulumi.Input<
    List<ServiceTaskSpecContainerSpecMountVolumeOptionsLabel>?
  >?
  labels,

  /// Populate volume with data from the target
  final pulumi.Input<bool?>? noCopy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driverName': ?driverName,
      'driverOptions': ?driverOptions,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTaskSpecContainerSpecMountVolumeOptionsLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTaskSpecContainerSpecMountVolumeOptionsLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noCopy': ?noCopy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driverName: pulumi.decodeOptionalInput(
        map['driverName'],
        pulumi.decodeString,
      ),
      driverOptions: pulumi.decodeOptionalInput(
        map['driverOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTaskSpecContainerSpecMountVolumeOptionsLabel.fromMap,
        ),
      ),
      noCopy: pulumi.decodeOptionalInput(map['noCopy'], pulumi.decodeBool),
    );
  }
}
