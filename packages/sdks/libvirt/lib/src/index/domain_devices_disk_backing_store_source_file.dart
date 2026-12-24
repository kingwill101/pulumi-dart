// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_file_sec_label.dart';

class const DomainDevicesDiskBackingStoreSourceFile({
  /// Sets the file descriptor group for the file specified in the backing store source.
  final pulumi.Input<String?>? fdGroup,

  /// Specifies the actual file referenced in the backing store source configuration.
  final pulumi.Input<String?>? file,

  /// Configures the security label associated with the file in the backing store source.
  final pulumi.Input<List<DomainDevicesDiskBackingStoreSourceFileSecLabel>?>?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fdGroup': ?fdGroup,
      'file': ?file,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceFileSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceFileSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fdGroup: pulumi.decodeOptionalInput(map['fdGroup'], pulumi.decodeString),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskBackingStoreSourceFileSecLabel.fromMap,
        ),
      ),
    );
  }
}
