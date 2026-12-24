// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_healthchecks_result_http_config.dart';
import 'get_healthchecks_result_tcp_config.dart';

class const GetHealthchecksResult({
  /// The hostname or IP address of the origin server to run health checks on.
  required final pulumi.Input<String> address,

  /// A list of regions from which to run health checks. Null means Cloudflare will pick a default region.
  required final pulumi.Input<List<String>> checkRegions,

  /// The number of consecutive fails required from a health check before changing the health to unhealthy.
  required final pulumi.Input<int> consecutiveFails,

  /// The number of consecutive successes required from a health check before changing the health to healthy.
  required final pulumi.Input<int> consecutiveSuccesses,
  required final pulumi.Input<String> createdOn,

  /// A human-readable description of the health check.
  required final pulumi.Input<String> description,

  /// The current failure reason if status is unhealthy.
  required final pulumi.Input<String> failureReason,

  /// Parameters specific to an HTTP or HTTPS health check.
  required final pulumi.Input<GetHealthchecksResultHttpConfig> httpConfig,

  /// Identifier
  required final pulumi.Input<String> id,

  /// The interval between each health check. Shorter intervals may give quicker notifications if the origin status changes, but will increase load on the origin as we check from multiple locations.
  required final pulumi.Input<int> interval,
  required final pulumi.Input<String> modifiedOn,

  /// A short name to identify the health check. Only alphanumeric characters, hyphens and underscores are allowed.
  required final pulumi.Input<String> name,

  /// The number of retries to attempt in case of a timeout before marking the origin as unhealthy. Retries are attempted immediately.
  required final pulumi.Input<int> retries,

  /// The current status of the origin server according to the health check.
  /// Available values: "unknown", "healthy", "unhealthy", "suspended".
  required final pulumi.Input<String> status,

  /// If suspended, no health checks are sent to the origin.
  required final pulumi.Input<bool> suspended,

  /// Parameters specific to TCP health check.
  required final pulumi.Input<GetHealthchecksResultTcpConfig> tcpConfig,

  /// The timeout (in seconds) before marking the health check as failed.
  required final pulumi.Input<int> timeout,

  /// The protocol to use for the health check. Currently supported protocols are 'HTTP', 'HTTPS' and 'TCP'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'checkRegions': checkRegions,
      'consecutiveFails': consecutiveFails,
      'consecutiveSuccesses': consecutiveSuccesses,
      'createdOn': createdOn,
      'description': description,
      'failureReason': failureReason,
      'httpConfig':
          pulumi.Input.mapInputValue<
            GetHealthchecksResultHttpConfig,
            Map<String, dynamic>
          >(httpConfig, (value) => value.toMap()),
      'id': id,
      'interval': interval,
      'modifiedOn': modifiedOn,
      'name': name,
      'retries': retries,
      'status': status,
      'suspended': suspended,
      'tcpConfig':
          pulumi.Input.mapInputValue<
            GetHealthchecksResultTcpConfig,
            Map<String, dynamic>
          >(tcpConfig, (value) => value.toMap()),
      'timeout': timeout,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      checkRegions: pulumi.decodeInput(
        map['checkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      consecutiveFails: pulumi.decodeInput(
        map['consecutiveFails'],
        pulumi.decodeInt,
      ),
      consecutiveSuccesses: pulumi.decodeInput(
        map['consecutiveSuccesses'],
        pulumi.decodeInt,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      failureReason: pulumi.decodeInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      httpConfig: pulumi.decodeObjectInput(
        map['httpConfig'],
        GetHealthchecksResultHttpConfig.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      retries: pulumi.decodeInput(map['retries'], pulumi.decodeInt),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      suspended: pulumi.decodeInput(map['suspended'], pulumi.decodeBool),
      tcpConfig: pulumi.decodeObjectInput(
        map['tcpConfig'],
        GetHealthchecksResultTcpConfig.fromMap,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
