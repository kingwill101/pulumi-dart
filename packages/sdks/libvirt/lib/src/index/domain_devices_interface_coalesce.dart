// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_coalesce_rx.dart';

class const DomainDevicesInterfaceCoalesce({
  /// Controls the coalescing settings specifically for received network packets at the interface.
  final pulumi.Input<DomainDevicesInterfaceCoalesceRx?>? rx,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rx':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceCoalesceRx,
            Map<String, dynamic>
          >(rx, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rx: pulumi.decodeOptionalObjectInput(
        map['rx'],
        DomainDevicesInterfaceCoalesceRx.fromMap,
      ),
    );
  }
}
