// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceBackend({
  final pulumi.Input<String?>? fqdn,
  final pulumi.Input<String?>? hostname,

  /// Specifies the log file location for the network interface backend.
  final pulumi.Input<String?>? logFile,

  /// Controls whether the backend uses a tap device.
  final pulumi.Input<String?>? tap,

  /// Configures the type of backend for the interface, specifying how the interface connects to the underlying hardware.
  final pulumi.Input<String?>? type,

  /// Controls whether the vhost user mode is enabled for the interface, optimizing network performance by using shared memory.
  final pulumi.Input<String?>? vhost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'hostname': ?hostname,
      'logFile': ?logFile,
      'tap': ?tap,
      'type': ?type,
      'vhost': ?vhost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      logFile: pulumi.decodeOptionalInput(map['logFile'], pulumi.decodeString),
      tap: pulumi.decodeOptionalInput(map['tap'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vhost: pulumi.decodeOptionalInput(map['vhost'], pulumi.decodeString),
    );
  }
}
