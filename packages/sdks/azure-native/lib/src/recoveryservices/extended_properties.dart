// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_exclusion_properties.dart';

/// Extended Properties for Azure IaasVM Backup.
class const ExtendedProperties({
  /// Extended Properties for Disk Exclusion.
  final pulumi.Input<DiskExclusionProperties?>? diskExclusionProperties,

  /// Linux VM name
  final pulumi.Input<String?>? linuxVmApplicationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskExclusionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiskExclusionProperties,
            Map<String, dynamic>
          >(diskExclusionProperties, (value) => value.toMap()),
      'linuxVmApplicationName': ?linuxVmApplicationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskExclusionProperties: pulumi.decodeOptionalObjectInput(
        map['diskExclusionProperties'],
        DiskExclusionProperties.fromMap,
      ),
      linuxVmApplicationName: pulumi.decodeOptionalInput(
        map['linuxVmApplicationName'],
        pulumi.decodeString,
      ),
    );
  }
}
