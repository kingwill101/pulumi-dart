// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_check_grpc_health_check.dart';
import 'health_check_grpc_tls_health_check.dart';
import 'health_check_http2_health_check.dart';
import 'health_check_http_health_check.dart';
import 'health_check_https_health_check.dart';
import 'health_check_log_config.dart';
import 'health_check_ssl_health_check.dart';
import 'health_check_tcp_health_check.dart';

/// Input properties used for looking up and filtering HealthCheck resources.
class const HealthCheckState({
  /// How often (in seconds) to send a health check. The default value is 5
  /// seconds.
  final pulumi.Input<int?>? checkIntervalSec,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource. Provide this property when
  /// you create the resource.
  final pulumi.Input<String?>? description,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckGrpcHealthCheck?>? grpcHealthCheck,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckGrpcTlsHealthCheck?>? grpcTlsHealthCheck,

  /// A so-far unhealthy instance will be marked healthy after this many
  /// consecutive successes. The default value is 2.
  final pulumi.Input<int?>? healthyThreshold,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckHttp2HealthCheck?>? http2HealthCheck,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckHttpHealthCheck?>? httpHealthCheck,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckHttpsHealthCheck?>? httpsHealthCheck,

  /// Configure logging on this health check.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckLogConfig?>? logConfig,

  /// Name of the resource. Provided by the client when the resource is
  /// created. The name must be 1-63 characters long, and comply with
  /// RFC1035.  Specifically, the name must be 1-63 characters long and
  /// match the regular expression `a-z?` which means
  /// the first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the
  /// last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The list of cloud regions from which health checks are performed. If
  /// any regions are specified, then exactly 3 regions should be specified.
  /// The region names must be valid names of Google Cloud regions. This can
  /// only be set for global health check. If this list is non-empty, then
  /// there are restrictions on what other health check fields are supported
  /// and what other resources can use this health check:
  /// * SSL, HTTP2, and GRPC protocols are not supported.
  /// * The TCP request field is not supported.
  /// * The proxyHeader field for HTTP, HTTPS, and TCP is not supported.
  /// * The checkIntervalSec field must be at least 30.
  /// * The health check cannot be used with BackendService nor with managed
  /// instance group auto-healing.
  final pulumi.Input<List<String>?>? sourceRegions,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckSslHealthCheck?>? sslHealthCheck,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<HealthCheckTcpHealthCheck?>? tcpHealthCheck,

  /// How long (in seconds) to wait before claiming failure.
  /// The default value is 5 seconds.  It is invalid for timeoutSec to have
  /// greater value than checkIntervalSec.
  final pulumi.Input<int?>? timeoutSec,

  /// The type of the health check. One of HTTP, HTTPS, TCP, or SSL.
  final pulumi.Input<String?>? type,

  /// A so-far healthy instance will be marked unhealthy after this many
  /// consecutive failures. The default value is 2.
  final pulumi.Input<int?>? unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkIntervalSec': ?checkIntervalSec,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'grpcHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckGrpcHealthCheck,
            Map<String, dynamic>
          >(grpcHealthCheck, (value) => value.toMap()),
      'grpcTlsHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckGrpcTlsHealthCheck,
            Map<String, dynamic>
          >(grpcTlsHealthCheck, (value) => value.toMap()),
      'healthyThreshold': ?healthyThreshold,
      'http2HealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckHttp2HealthCheck,
            Map<String, dynamic>
          >(http2HealthCheck, (value) => value.toMap()),
      'httpHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckHttpHealthCheck,
            Map<String, dynamic>
          >(httpHealthCheck, (value) => value.toMap()),
      'httpsHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckHttpsHealthCheck,
            Map<String, dynamic>
          >(httpsHealthCheck, (value) => value.toMap()),
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'sourceRegions': ?sourceRegions,
      'sslHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckSslHealthCheck,
            Map<String, dynamic>
          >(sslHealthCheck, (value) => value.toMap()),
      'tcpHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            HealthCheckTcpHealthCheck,
            Map<String, dynamic>
          >(tcpHealthCheck, (value) => value.toMap()),
      'timeoutSec': ?timeoutSec,
      'type': ?type,
      'unhealthyThreshold': ?unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkIntervalSec: pulumi.decodeOptionalInput(
        map['checkIntervalSec'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      grpcHealthCheck: pulumi.decodeOptionalObjectInput(
        map['grpcHealthCheck'],
        HealthCheckGrpcHealthCheck.fromMap,
      ),
      grpcTlsHealthCheck: pulumi.decodeOptionalObjectInput(
        map['grpcTlsHealthCheck'],
        HealthCheckGrpcTlsHealthCheck.fromMap,
      ),
      healthyThreshold: pulumi.decodeOptionalInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      http2HealthCheck: pulumi.decodeOptionalObjectInput(
        map['http2HealthCheck'],
        HealthCheckHttp2HealthCheck.fromMap,
      ),
      httpHealthCheck: pulumi.decodeOptionalObjectInput(
        map['httpHealthCheck'],
        HealthCheckHttpHealthCheck.fromMap,
      ),
      httpsHealthCheck: pulumi.decodeOptionalObjectInput(
        map['httpsHealthCheck'],
        HealthCheckHttpsHealthCheck.fromMap,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        HealthCheckLogConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      sourceRegions: pulumi.decodeOptionalInput(
        map['sourceRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sslHealthCheck: pulumi.decodeOptionalObjectInput(
        map['sslHealthCheck'],
        HealthCheckSslHealthCheck.fromMap,
      ),
      tcpHealthCheck: pulumi.decodeOptionalObjectInput(
        map['tcpHealthCheck'],
        HealthCheckTcpHealthCheck.fromMap,
      ),
      timeoutSec: pulumi.decodeOptionalInput(
        map['timeoutSec'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      unhealthyThreshold: pulumi.decodeOptionalInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
