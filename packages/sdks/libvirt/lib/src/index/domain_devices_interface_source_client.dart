// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_client_local.dart';

class const DomainDevicesInterfaceSourceClient({
  /// Specifies the address of the client for the network interface.
  final pulumi.Input<String?>? address,

  /// Controls local UDP settings for the network interface, managing configurations for local UDP traffic.
  final pulumi.Input<DomainDevicesInterfaceSourceClientLocal?>? local,

  /// Specifies the port for the client source of the network interface.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceClientLocal,
            Map<String, dynamic>
          >(local, (value) => value.toMap()),
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      local: pulumi.decodeOptionalObjectInput(
        map['local'],
        DomainDevicesInterfaceSourceClientLocal.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
