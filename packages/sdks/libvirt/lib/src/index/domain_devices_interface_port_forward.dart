// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_port_forward_range.dart';

class const DomainDevicesInterfacePortForward({
  /// Specifies the address to which packets are forwarded.
  final pulumi.Input<String?>? address,

  /// Sets the device associated with the port forwarding configuration.
  final pulumi.Input<String?>? dev,

  /// Configures the protocol used for port forwarding (e.g., TCP or UDP).
  required final pulumi.Input<String> proto,

  /// Defines the range of ports to be forwarded.
  final pulumi.Input<List<DomainDevicesInterfacePortForwardRange>?>? ranges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'dev': ?dev,
      'proto': proto,
      'ranges':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesInterfacePortForwardRange>,
            List<Map<String, dynamic>>
          >(
            ranges,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesInterfacePortForwardRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
      proto: pulumi.decodeInput(map['proto'], pulumi.decodeString),
      ranges: pulumi.decodeOptionalInput(
        map['ranges'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesInterfacePortForwardRange.fromMap,
        ),
      ),
    );
  }
}
