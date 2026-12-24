// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_connection_pool.dart';
import 'get_virtual_node_spec_listener_health_check.dart';
import 'get_virtual_node_spec_listener_outlier_detection.dart';
import 'get_virtual_node_spec_listener_port_mapping.dart';
import 'get_virtual_node_spec_listener_timeout.dart';
import 'get_virtual_node_spec_listener_tl.dart';

class const GetVirtualNodeSpecListener({
  /// Connection pool information for the listener. See `spec.listener.connection_pool` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerConnectionPool>>
  connectionPools,

  /// Health check information for the listener. See `spec.listener.health_check` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerHealthCheck>>
  healthChecks,

  /// Outlier detection information for the listener. See `spec.listener.outlier_detection` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerOutlierDetection>>
  outlierDetections,

  /// Port mapping information for the listener. See `spec.listener.port_mapping` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerPortMapping>>
  portMappings,

  /// Timeouts for different protocols. See `spec.listener.timeout` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeout>> timeouts,

  /// TLS properties for the listener. See `spec.listener.tls` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTl>> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPools':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerConnectionPool>,
            List<Map<String, dynamic>>
          >(
            connectionPools,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerConnectionPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthChecks':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerHealthCheck>,
            List<Map<String, dynamic>>
          >(
            healthChecks,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerHealthCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outlierDetections':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerOutlierDetection>,
            List<Map<String, dynamic>>
          >(
            outlierDetections,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerOutlierDetection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portMappings':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerPortMapping>,
            List<Map<String, dynamic>>
          >(
            portMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerPortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeout>,
            List<Map<String, dynamic>>
          >(
            timeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tls':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTl>,
            List<Map<String, dynamic>>
          >(
            tls,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTl,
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
          GetVirtualNodeSpecListenerConnectionPool.fromMap,
        ),
      ),
      healthChecks: pulumi.decodeInput(
        map['healthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerHealthCheck.fromMap,
        ),
      ),
      outlierDetections: pulumi.decodeInput(
        map['outlierDetections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerOutlierDetection.fromMap,
        ),
      ),
      portMappings: pulumi.decodeInput(
        map['portMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerPortMapping.fromMap,
        ),
      ),
      timeouts: pulumi.decodeInput(
        map['timeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeout.fromMap,
        ),
      ),
      tls: pulumi.decodeInput(
        map['tls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTl.fromMap,
        ),
      ),
    );
  }
}
