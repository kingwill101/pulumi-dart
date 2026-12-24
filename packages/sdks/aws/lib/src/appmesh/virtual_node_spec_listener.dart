// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_connection_pool.dart';
import 'virtual_node_spec_listener_health_check.dart';
import 'virtual_node_spec_listener_outlier_detection.dart';
import 'virtual_node_spec_listener_port_mapping.dart';
import 'virtual_node_spec_listener_timeout.dart';
import 'virtual_node_spec_listener_tls.dart';

class const VirtualNodeSpecListener({
  /// Connection pool information for the listener. See `spec.listener.connection_pool` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerConnectionPool?>? connectionPool,

  /// Health check information for the listener. See `spec.listener.health_check` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerHealthCheck?>? healthCheck,

  /// Outlier detection information for the listener. See `spec.listener.outlier_detection` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerOutlierDetection?>?
  outlierDetection,

  /// Port mapping information for the listener. See `spec.listener.port_mapping` Block for details.
  required final pulumi.Input<VirtualNodeSpecListenerPortMapping> portMapping,

  /// Timeouts for different protocols. See `spec.listener.timeout` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeout?>? timeout,

  /// TLS properties for the listener. See `spec.listener.tls` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTls?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPool':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerConnectionPool,
            Map<String, dynamic>
          >(connectionPool, (value) => value.toMap()),
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'outlierDetection':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerOutlierDetection,
            Map<String, dynamic>
          >(outlierDetection, (value) => value.toMap()),
      'portMapping':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecListenerPortMapping,
            Map<String, dynamic>
          >(portMapping, (value) => value.toMap()),
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPool: pulumi.decodeOptionalObjectInput(
        map['connectionPool'],
        VirtualNodeSpecListenerConnectionPool.fromMap,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        VirtualNodeSpecListenerHealthCheck.fromMap,
      ),
      outlierDetection: pulumi.decodeOptionalObjectInput(
        map['outlierDetection'],
        VirtualNodeSpecListenerOutlierDetection.fromMap,
      ),
      portMapping: pulumi.decodeObjectInput(
        map['portMapping'],
        VirtualNodeSpecListenerPortMapping.fromMap,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        VirtualNodeSpecListenerTimeout.fromMap,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        VirtualNodeSpecListenerTls.fromMap,
      ),
    );
  }
}
