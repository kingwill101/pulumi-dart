// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_claim_resource_k8s_io_v1beta2.dart';

/// ResourceClaimSpec defines what is being requested in a ResourceClaim and how to configure it.
class const ResourceClaimSpecResourceK8sIoV1beta2({
  /// Devices defines how to request devices.
  final pulumi.Input<DeviceClaimResourceK8sIoV1beta2?>? devices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceClaimResourceK8sIoV1beta2,
            Map<String, dynamic>
          >(devices, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devices: pulumi.decodeOptionalObjectInput(
        map['devices'],
        DeviceClaimResourceK8sIoV1beta2.fromMap,
      ),
    );
  }
}
