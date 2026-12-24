// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_server_local.dart';

class const DomainDevicesInterfaceSourceServer({
  /// Sets the address of the server that the network interface will connect to.
  final pulumi.Input<String?>? address,

  /// Controls local UDP settings for the network interface, managing configurations for local UDP traffic.
  final pulumi.Input<DomainDevicesInterfaceSourceServerLocal?>? local,

  /// Sets the port number used by the network interface to connect to the specified server.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceServerLocal,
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
        DomainDevicesInterfaceSourceServerLocal.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
