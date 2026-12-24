// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_mdev_source_address.dart';

class const DomainDevicesHostdevSubsysMDevSource({
  /// Sets the address for the source of the multimedia subsystem device.
  final pulumi.Input<DomainDevicesHostdevSubsysMDevSourceAddress?>? address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysMDevSourceAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesHostdevSubsysMDevSourceAddress.fromMap,
      ),
    );
  }
}
