// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_claim_patch.dart';

/// ResourceClaimSpec defines what is being requested in a ResourceClaim and how to configure it.
class const ResourceClaimSpecPatch({
  /// Devices defines how to request devices.
  final pulumi.Input<DeviceClaimPatch?>? devices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceClaimPatch,
            Map<String, dynamic>
          >(devices, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devices: pulumi.decodeOptionalObjectInput(
        map['devices'],
        DeviceClaimPatch.fromMap,
      ),
    );
  }
}
