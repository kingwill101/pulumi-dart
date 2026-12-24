// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment container liveness/readiness probe configuration.
class ProbeSettingsResponse {
  /// The number of failures to allow before returning an unhealthy status.
  final pulumi.Input<int?>? failureThreshold;

  /// The delay before the first probe in ISO 8601 format.
  final pulumi.Input<String?>? initialDelay;

  /// The length of time between probes in ISO 8601 format.
  final pulumi.Input<String?>? period;

  /// The number of successful probes before returning a healthy status.
  final pulumi.Input<int?>? successThreshold;

  /// The probe timeout in ISO 8601 format.
  final pulumi.Input<String?>? timeout;

  /// Creates a new [ProbeSettingsResponse].
  /// [failureThreshold] The number of failures to allow before returning an unhealthy status.
  /// [initialDelay] The delay before the first probe in ISO 8601 format.
  /// [period] The length of time between probes in ISO 8601 format.
  /// [successThreshold] The number of successful probes before returning a healthy status.
  /// [timeout] The probe timeout in ISO 8601 format.
  new({
    pulumi.Input<int?>? failureThreshold,
    this.initialDelay,
    pulumi.Input<String?>? period,
    pulumi.Input<int?>? successThreshold,
    pulumi.Input<String?>? timeout,
  }) : failureThreshold = failureThreshold ?? pulumi.Input.fromValue(30),
       period = period ?? pulumi.Input.fromValue('PT10S'),
       successThreshold = successThreshold ?? pulumi.Input.fromValue(1),
       timeout = timeout ?? pulumi.Input.fromValue('PT2S');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': ?failureThreshold,
      'initialDelay': ?initialDelay,
      'period': ?period,
      'successThreshold': ?successThreshold,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      initialDelay: pulumi.decodeOptionalInput(
        map['initialDelay'],
        pulumi.decodeString,
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
      successThreshold: pulumi.decodeOptionalInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
