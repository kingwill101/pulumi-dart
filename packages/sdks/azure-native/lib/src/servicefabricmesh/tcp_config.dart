// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_destination.dart';

/// Describes the tcp configuration for external connectivity for this network.
class const TcpConfig({
  /// Describes destination endpoint for routing traffic.
  required final pulumi.Input<GatewayDestination> destination,

  /// tcp gateway config name.
  required final pulumi.Input<String> name,

  /// Specifies the port at which the service endpoint below needs to be exposed.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<GatewayDestination, Map<String, dynamic>>(
            destination,
            (value) => value.toMap(),
          ),
      'name': name,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        GatewayDestination.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
