// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_detail.dart';

/// Properties for device pool.
class const DevicePoolProperties({
  /// Custom Location Name for the pool, default: &lt;DevicePoolName&gt;-CL
  final pulumi.Input<String?>? customLocationName,

  /// List of machines in device pool.
  final pulumi.Input<List<DeviceDetail>?>? devices,

  /// Managed resource group name for the pool
  final pulumi.Input<String?>? managedResourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customLocationName': ?customLocationName,
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceDetail>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<DeviceDetail, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'managedResourceGroup': ?managedResourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocationName: pulumi.decodeOptionalInput(
        map['customLocationName'],
        pulumi.decodeString,
      ),
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) => pulumi.decodeObjectList(value, DeviceDetail.fromMap),
      ),
      managedResourceGroup: pulumi.decodeOptionalInput(
        map['managedResourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
