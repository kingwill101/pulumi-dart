// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_mount_volume_options_label.dart';

class const ContainerMountVolumeOptions({
  /// Name of the driver to use to create the volume.
  final pulumi.Input<String?>? driverName,

  /// key/value map of driver specific options.
  final pulumi.Input<Map<String, String>?>? driverOptions,

  /// User-defined key/value metadata.
  final pulumi.Input<List<ContainerMountVolumeOptionsLabel>?>? labels,

  /// Populate volume with data from the target.
  final pulumi.Input<bool?>? noCopy,

  /// Path within the volume to mount. Requires docker server version 1.45 or higher.
  final pulumi.Input<String?>? subpath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driverName': ?driverName,
      'driverOptions': ?driverOptions,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerMountVolumeOptionsLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerMountVolumeOptionsLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noCopy': ?noCopy,
      'subpath': ?subpath,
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
          ContainerMountVolumeOptionsLabel.fromMap,
        ),
      ),
      noCopy: pulumi.decodeOptionalInput(map['noCopy'], pulumi.decodeBool),
      subpath: pulumi.decodeOptionalInput(map['subpath'], pulumi.decodeString),
    );
  }
}
