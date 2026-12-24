// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_bandwidth_inbound.dart';
import 'domain_devices_interface_bandwidth_outbound.dart';

class const DomainDevicesInterfaceBandwidth({
  /// Defines outbound bandwidth settings for the interface, managing traffic shaping and quality of service for outgoing traffic.
  final pulumi.Input<DomainDevicesInterfaceBandwidthInbound?>? inbound,

  /// Defines outbound bandwidth settings for the interface, managing traffic shaping and quality of service for outgoing traffic.
  final pulumi.Input<DomainDevicesInterfaceBandwidthOutbound?>? outbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inbound':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceBandwidthInbound,
            Map<String, dynamic>
          >(inbound, (value) => value.toMap()),
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceBandwidthOutbound,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inbound: pulumi.decodeOptionalObjectInput(
        map['inbound'],
        DomainDevicesInterfaceBandwidthInbound.fromMap,
      ),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        DomainDevicesInterfaceBandwidthOutbound.fromMap,
      ),
    );
  }
}
