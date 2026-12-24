// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_healthcheck_http_config.dart';
import 'get_healthcheck_tcp_config.dart';

/// Result data returned by getHealthcheck.
class const GetHealthcheckResult({
  /// The hostname or IP address of the origin server to run health checks on.
  final String? address,

  /// A list of regions from which to run health checks. Null means Cloudflare will pick a default region.
  final List<String>? checkRegions,

  /// The number of consecutive fails required from a health check before changing the health to unhealthy.
  final int? consecutiveFails,

  /// The number of consecutive successes required from a health check before changing the health to healthy.
  final int? consecutiveSuccesses,
  final String? createdOn,

  /// A human-readable description of the health check.
  final String? description,

  /// The current failure reason if status is unhealthy.
  final String? failureReason,

  /// Identifier
  final String? healthcheckId,

  /// Parameters specific to an HTTP or HTTPS health check.
  final GetHealthcheckHttpConfig? httpConfig,

  /// Identifier
  final String? id,

  /// The interval between each health check. Shorter intervals may give quicker notifications if the origin status changes, but will increase load on the origin as we check from multiple locations.
  final int? interval,
  final String? modifiedOn,

  /// A short name to identify the health check. Only alphanumeric characters, hyphens and underscores are allowed.
  final String? name,

  /// The number of retries to attempt in case of a timeout before marking the origin as unhealthy. Retries are attempted immediately.
  final int? retries,

  /// The current status of the origin server according to the health check.
  /// Available values: "unknown", "healthy", "unhealthy", "suspended".
  final String? status,

  /// If suspended, no health checks are sent to the origin.
  final bool? suspended,

  /// Parameters specific to TCP health check.
  final GetHealthcheckTcpConfig? tcpConfig,

  /// The timeout (in seconds) before marking the health check as failed.
  final int? timeout,

  /// The protocol to use for the health check. Currently supported protocols are 'HTTP', 'HTTPS' and 'TCP'.
  final String? type,

  /// Identifier
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'checkRegions': ?checkRegions,
      'consecutiveFails': ?consecutiveFails,
      'consecutiveSuccesses': ?consecutiveSuccesses,
      'createdOn': ?createdOn,
      'description': ?description,
      'failureReason': ?failureReason,
      'healthcheckId': ?healthcheckId,
      'httpConfig': ?httpConfig?.toMap(),
      'id': ?id,
      'interval': ?interval,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'retries': ?retries,
      'status': ?status,
      'suspended': ?suspended,
      'tcpConfig': ?tcpConfig?.toMap(),
      'timeout': ?timeout,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptional(map['address'], pulumi.decodeString),
      checkRegions: pulumi.decodeOptional(
        map['checkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      consecutiveFails: pulumi.decodeOptional(
        map['consecutiveFails'],
        pulumi.decodeInt,
      ),
      consecutiveSuccesses: pulumi.decodeOptional(
        map['consecutiveSuccesses'],
        pulumi.decodeInt,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      healthcheckId: pulumi.decodeOptional(
        map['healthcheckId'],
        pulumi.decodeString,
      ),
      httpConfig: pulumi.decodeNullableObject(
        map['httpConfig'],
        GetHealthcheckHttpConfig.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      retries: pulumi.decodeOptional(map['retries'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      suspended: pulumi.decodeOptional(map['suspended'], pulumi.decodeBool),
      tcpConfig: pulumi.decodeNullableObject(
        map['tcpConfig'],
        GetHealthcheckTcpConfig.fromMap,
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
