// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_listener_connection_pool.dart';
import 'get_virtual_gateway_spec_listener_health_check.dart';
import 'get_virtual_gateway_spec_listener_port_mapping.dart';
import 'get_virtual_gateway_spec_listener_tl.dart';

class const GetVirtualGatewaySpecListener({
  required final pulumi.Input<List<GetVirtualGatewaySpecListenerConnectionPool>>
  connectionPools,
  required final pulumi.Input<List<GetVirtualGatewaySpecListenerHealthCheck>>
  healthChecks,
  required final pulumi.Input<List<GetVirtualGatewaySpecListenerPortMapping>>
  portMappings,
  required final pulumi.Input<List<GetVirtualGatewaySpecListenerTl>> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPools':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerConnectionPool>,
            List<Map<String, dynamic>>
          >(
            connectionPools,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerConnectionPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthChecks':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerHealthCheck>,
            List<Map<String, dynamic>>
          >(
            healthChecks,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerHealthCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portMappings':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerPortMapping>,
            List<Map<String, dynamic>>
          >(
            portMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerPortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tls':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTl>,
            List<Map<String, dynamic>>
          >(
            tls,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPools: pulumi.decodeInput(
        map['connectionPools'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerConnectionPool.fromMap,
        ),
      ),
      healthChecks: pulumi.decodeInput(
        map['healthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerHealthCheck.fromMap,
        ),
      ),
      portMappings: pulumi.decodeInput(
        map['portMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerPortMapping.fromMap,
        ),
      ),
      tls: pulumi.decodeInput(
        map['tls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTl.fromMap,
        ),
      ),
    );
  }
}
