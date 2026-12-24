// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_volume_configuration.dart';

/// The Disk Configuration Details.
class const DiskConfiguration({
  /// The disk configuration for the db volume. For HANA, Required volumes are: ['hana/data', 'hana/log', hana/shared', 'usr/sap', 'os'], Optional volume : ['backup'].
  final pulumi.Input<Map<String, DiskVolumeConfiguration>?>?
  diskVolumeConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskVolumeConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DiskVolumeConfiguration>,
            Map<String, Map<String, dynamic>>
          >(
            diskVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DiskVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskVolumeConfigurations: pulumi.decodeOptionalInput(
        map['diskVolumeConfigurations'],
        (value) =>
            pulumi.decodeObjectMap(value, DiskVolumeConfiguration.fromMap),
      ),
    );
  }
}
