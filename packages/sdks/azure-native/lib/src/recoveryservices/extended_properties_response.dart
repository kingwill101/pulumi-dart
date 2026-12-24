// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_exclusion_properties_response.dart';

/// Extended Properties for Azure IaasVM Backup.
class const ExtendedPropertiesResponse({
  /// Extended Properties for Disk Exclusion.
  final pulumi.Input<DiskExclusionPropertiesResponse?>? diskExclusionProperties,

  /// Linux VM name
  final pulumi.Input<String?>? linuxVmApplicationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskExclusionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiskExclusionPropertiesResponse,
            Map<String, dynamic>
          >(diskExclusionProperties, (value) => value.toMap()),
      'linuxVmApplicationName': ?linuxVmApplicationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskExclusionProperties: pulumi.decodeOptionalObjectInput(
        map['diskExclusionProperties'],
        DiskExclusionPropertiesResponse.fromMap,
      ),
      linuxVmApplicationName: pulumi.decodeOptionalInput(
        map['linuxVmApplicationName'],
        pulumi.decodeString,
      ),
    );
  }
}
