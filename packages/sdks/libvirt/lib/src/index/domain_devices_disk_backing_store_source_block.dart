// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_block_sec_label.dart';

class const DomainDevicesDiskBackingStoreSourceBlock({
  /// Sets the device path for the block source of the backing store, defining the physical location of the data.
  final pulumi.Input<String?>? dev,

  /// Specifies security label settings for the block source in the backing store, managing access controls.
  final pulumi.Input<List<DomainDevicesDiskBackingStoreSourceBlockSecLabel>?>?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dev': ?dev,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceBlockSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceBlockSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskBackingStoreSourceBlockSecLabel.fromMap,
        ),
      ),
    );
  }
}
