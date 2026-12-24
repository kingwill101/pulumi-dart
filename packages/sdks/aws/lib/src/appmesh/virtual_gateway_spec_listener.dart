// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_connection_pool.dart';
import 'virtual_gateway_spec_listener_health_check.dart';
import 'virtual_gateway_spec_listener_port_mapping.dart';
import 'virtual_gateway_spec_listener_tls.dart';

class const VirtualGatewaySpecListener({
  /// Connection pool information for the listener. See `connectionPool` Block for details.
  final pulumi.Input<VirtualGatewaySpecListenerConnectionPool?>? connectionPool,

  /// Health check information for the listener. See `healthCheck` Block for details.
  final pulumi.Input<VirtualGatewaySpecListenerHealthCheck?>? healthCheck,

  /// Port mapping information for the listener. See `portMapping` Block for details.
  required final pulumi.Input<VirtualGatewaySpecListenerPortMapping>
  portMapping,

  /// TLS properties for the listener. See `spec.listener.tls` Block for details.
  final pulumi.Input<VirtualGatewaySpecListenerTls?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPool':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerConnectionPool,
            Map<String, dynamic>
          >(connectionPool, (value) => value.toMap()),
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'portMapping':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecListenerPortMapping,
            Map<String, dynamic>
          >(portMapping, (value) => value.toMap()),
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPool: pulumi.decodeOptionalObjectInput(
        map['connectionPool'],
        VirtualGatewaySpecListenerConnectionPool.fromMap,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        VirtualGatewaySpecListenerHealthCheck.fromMap,
      ),
      portMapping: pulumi.decodeObjectInput(
        map['portMapping'],
        VirtualGatewaySpecListenerPortMapping.fromMap,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        VirtualGatewaySpecListenerTls.fromMap,
      ),
    );
  }
}
