// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_volume_sec_label.dart';

class const DomainDevicesDiskBackingStoreSourceVolume({
  /// Sets the mode for the volume source in the backing store configuration.
  final pulumi.Input<String?>? mode,

  /// Specifies the pool from which the volume source is derived in the backing store.
  final pulumi.Input<String?>? pool,

  /// Configures the security label settings for the volume in the backing store.
  final pulumi.Input<List<DomainDevicesDiskBackingStoreSourceVolumeSecLabel>?>?
  secLabels,

  /// Provides the volume definition used as the backing store source.
  final pulumi.Input<String?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'pool': ?pool,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceVolumeSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceVolumeSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volume': ?volume,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      pool: pulumi.decodeOptionalInput(map['pool'], pulumi.decodeString),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskBackingStoreSourceVolumeSecLabel.fromMap,
        ),
      ),
      volume: pulumi.decodeOptionalInput(map['volume'], pulumi.decodeString),
    );
  }
}
