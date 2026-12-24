// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_tpm_backend_passthrough_device.dart';

class const DomainDevicesTpmBackendPassthrough({
  /// Sets parameters for the passthrough device associated with the TPM.
  final pulumi.Input<DomainDevicesTpmBackendPassthroughDevice?>? device,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'device':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendPassthroughDevice,
            Map<String, dynamic>
          >(device, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      device: pulumi.decodeOptionalObjectInput(
        map['device'],
        DomainDevicesTpmBackendPassthroughDevice.fromMap,
      ),
    );
  }
}
