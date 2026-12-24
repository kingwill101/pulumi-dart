// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_qemu_override_device.dart';

class const DomainQemuOverride({
  /// Devices provided to the guest domain
  final pulumi.Input<List<DomainQemuOverrideDevice>?>? devices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainQemuOverrideDevice>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  DomainQemuOverrideDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) =>
            pulumi.decodeObjectList(value, DomainQemuOverrideDevice.fromMap),
      ),
    );
  }
}
