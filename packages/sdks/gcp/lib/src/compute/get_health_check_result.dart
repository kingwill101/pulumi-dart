// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_health_check_grpc_health_check.dart';
import 'get_health_check_grpc_tls_health_check.dart';
import 'get_health_check_http2_health_check.dart';
import 'get_health_check_http_health_check.dart';
import 'get_health_check_https_health_check.dart';
import 'get_health_check_log_config.dart';
import 'get_health_check_ssl_health_check.dart';
import 'get_health_check_tcp_health_check.dart';

/// Result data returned by getHealthCheck.
class const GetHealthCheckResult({
  final int? checkIntervalSec,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final List<GetHealthCheckGrpcHealthCheck>? grpcHealthChecks,
  final List<GetHealthCheckGrpcTlsHealthCheck>? grpcTlsHealthChecks,
  final int? healthyThreshold,
  final List<GetHealthCheckHttp2HealthCheck>? http2HealthChecks,
  final List<GetHealthCheckHttpHealthCheck>? httpHealthChecks,
  final List<GetHealthCheckHttpsHealthCheck>? httpsHealthChecks,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetHealthCheckLogConfig>? logConfigs,
  final String? name,
  final String? project,
  final String? selfLink,
  final List<String>? sourceRegions,
  final List<GetHealthCheckSslHealthCheck>? sslHealthChecks,
  final List<GetHealthCheckTcpHealthCheck>? tcpHealthChecks,
  final int? timeoutSec,
  final String? type,
  final int? unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkIntervalSec': ?checkIntervalSec,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'grpcHealthChecks': ?switch (grpcHealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckGrpcHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'grpcTlsHealthChecks': ?switch (grpcTlsHealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckGrpcTlsHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'healthyThreshold': ?healthyThreshold,
      'http2HealthChecks': ?switch (http2HealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckHttp2HealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'httpHealthChecks': ?switch (httpHealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckHttpHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'httpsHealthChecks': ?switch (httpsHealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckHttpsHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'logConfigs': ?switch (logConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckLogConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'sourceRegions': ?sourceRegions,
      'sslHealthChecks': ?switch (sslHealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckSslHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tcpHealthChecks': ?switch (tcpHealthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHealthCheckTcpHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'timeoutSec': ?timeoutSec,
      'type': ?type,
      'unhealthyThreshold': ?unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkIntervalSec: pulumi.decodeOptional(
        map['checkIntervalSec'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      grpcHealthChecks: pulumi.decodeOptional(
        map['grpcHealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckGrpcHealthCheck.fromMap,
        ),
      ),
      grpcTlsHealthChecks: pulumi.decodeOptional(
        map['grpcTlsHealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckGrpcTlsHealthCheck.fromMap,
        ),
      ),
      healthyThreshold: pulumi.decodeOptional(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      http2HealthChecks: pulumi.decodeOptional(
        map['http2HealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckHttp2HealthCheck.fromMap,
        ),
      ),
      httpHealthChecks: pulumi.decodeOptional(
        map['httpHealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckHttpHealthCheck.fromMap,
        ),
      ),
      httpsHealthChecks: pulumi.decodeOptional(
        map['httpsHealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckHttpsHealthCheck.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logConfigs: pulumi.decodeOptional(
        map['logConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetHealthCheckLogConfig.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      sourceRegions: pulumi.decodeOptional(
        map['sourceRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sslHealthChecks: pulumi.decodeOptional(
        map['sslHealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckSslHealthCheck.fromMap,
        ),
      ),
      tcpHealthChecks: pulumi.decodeOptional(
        map['tcpHealthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHealthCheckTcpHealthCheck.fromMap,
        ),
      ),
      timeoutSec: pulumi.decodeOptional(map['timeoutSec'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unhealthyThreshold: pulumi.decodeOptional(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
