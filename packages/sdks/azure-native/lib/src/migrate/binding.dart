// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert.dart';
import 'port_mapping.dart';

/// Binding for a web application.
class const Binding({
  /// WebApplication certificate.
  final pulumi.Input<Cert?>? cert,

  /// Gets or sets the binding host name.
  final pulumi.Input<String?>? hostName,

  /// Gets or sets the IP Address.
  final pulumi.Input<String?>? ipAddress,

  /// Gets or sets the application port.
  final pulumi.Input<String?>? port,

  /// WebApplication port mapping.
  final pulumi.Input<PortMapping?>? portMapping,

  /// Gets or sets the protocol.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': ?pulumi.Input.mapOptionalInputValue<Cert, Map<String, dynamic>>(
        cert,
        (value) => value.toMap(),
      ),
      'hostName': ?hostName,
      'ipAddress': ?ipAddress,
      'port': ?port,
      'portMapping':
          ?pulumi.Input.mapOptionalInputValue<
            PortMapping,
            Map<String, dynamic>
          >(portMapping, (value) => value.toMap()),
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalObjectInput(map['cert'], Cert.fromMap),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      portMapping: pulumi.decodeOptionalObjectInput(
        map['portMapping'],
        PortMapping.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
