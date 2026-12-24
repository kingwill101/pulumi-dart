// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_response.dart';
import 'port_mapping_response.dart';

/// Binding for a web application.
class const BindingResponse({
  /// WebApplication certificate.
  final pulumi.Input<CertResponse?>? cert,

  /// Gets or sets the binding host name.
  final pulumi.Input<String?>? hostName,

  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets the IP Address.
  final pulumi.Input<String?>? ipAddress,

  /// Gets or sets the application port.
  final pulumi.Input<String?>? port,

  /// WebApplication port mapping.
  final pulumi.Input<PortMappingResponse?>? portMapping,

  /// Gets or sets the protocol.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert':
          ?pulumi.Input.mapOptionalInputValue<
            CertResponse,
            Map<String, dynamic>
          >(cert, (value) => value.toMap()),
      'hostName': ?hostName,
      'id': id,
      'ipAddress': ?ipAddress,
      'port': ?port,
      'portMapping':
          ?pulumi.Input.mapOptionalInputValue<
            PortMappingResponse,
            Map<String, dynamic>
          >(portMapping, (value) => value.toMap()),
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalObjectInput(map['cert'], CertResponse.fromMap),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      portMapping: pulumi.decodeOptionalObjectInput(
        map['portMapping'],
        PortMappingResponse.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
