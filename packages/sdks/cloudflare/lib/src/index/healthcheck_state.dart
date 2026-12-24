// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'healthcheck_http_config.dart';
import 'healthcheck_tcp_config.dart';

/// Input properties used for looking up and filtering Healthcheck resources.
class const HealthcheckState({
  /// The hostname or IP address of the origin server to run health checks on.
  final pulumi.Input<String?>? address,

  /// A list of regions from which to run health checks. Null means Cloudflare will pick a default region.
  final pulumi.Input<List<String>?>? checkRegions,

  /// The number of consecutive fails required from a health check before changing the health to unhealthy.
  final pulumi.Input<int?>? consecutiveFails,

  /// The number of consecutive successes required from a health check before changing the health to healthy.
  final pulumi.Input<int?>? consecutiveSuccesses,
  final pulumi.Input<String?>? createdOn,

  /// A human-readable description of the health check.
  final pulumi.Input<String?>? description,

  /// The current failure reason if status is unhealthy.
  final pulumi.Input<String?>? failureReason,

  /// Parameters specific to an HTTP or HTTPS health check.
  final pulumi.Input<HealthcheckHttpConfig?>? httpConfig,

  /// The interval between each health check. Shorter intervals may give quicker notifications if the origin status changes, but will increase load on the origin as we check from multiple locations.
  final pulumi.Input<int?>? interval,
  final pulumi.Input<String?>? modifiedOn,

  /// A short name to identify the health check. Only alphanumeric characters, hyphens and underscores are allowed.
  final pulumi.Input<String?>? name,

  /// The number of retries to attempt in case of a timeout before marking the origin as unhealthy. Retries are attempted immediately.
  final pulumi.Input<int?>? retries,

  /// The current status of the origin server according to the health check.
  /// Available values: "unknown", "healthy", "unhealthy", "suspended".
  final pulumi.Input<String?>? status,

  /// If suspended, no health checks are sent to the origin.
  final pulumi.Input<bool?>? suspended,

  /// Parameters specific to TCP health check.
  final pulumi.Input<HealthcheckTcpConfig?>? tcpConfig,

  /// The timeout (in seconds) before marking the health check as failed.
  final pulumi.Input<int?>? timeout,

  /// The protocol to use for the health check. Currently supported protocols are 'HTTP', 'HTTPS' and 'TCP'.
  final pulumi.Input<String?>? type,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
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
      'httpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HealthcheckHttpConfig,
            Map<String, dynamic>
          >(httpConfig, (value) => value.toMap()),
      'interval': ?interval,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'retries': ?retries,
      'status': ?status,
      'suspended': ?suspended,
      'tcpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HealthcheckTcpConfig,
            Map<String, dynamic>
          >(tcpConfig, (value) => value.toMap()),
      'timeout': ?timeout,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      checkRegions: pulumi.decodeOptionalInput(
        map['checkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      consecutiveFails: pulumi.decodeOptionalInput(
        map['consecutiveFails'],
        pulumi.decodeInt,
      ),
      consecutiveSuccesses: pulumi.decodeOptionalInput(
        map['consecutiveSuccesses'],
        pulumi.decodeInt,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      httpConfig: pulumi.decodeOptionalObjectInput(
        map['httpConfig'],
        HealthcheckHttpConfig.fromMap,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      suspended: pulumi.decodeOptionalInput(
        map['suspended'],
        pulumi.decodeBool,
      ),
      tcpConfig: pulumi.decodeOptionalObjectInput(
        map['tcpConfig'],
        HealthcheckTcpConfig.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
