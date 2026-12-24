// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error.dart';

/// Monitoring Setting properties payload
class const MonitoringSettingProperties({
  /// Target application insight instrumentation key, null or whitespace include empty will disable monitoringSettings
  final pulumi.Input<String?>? appInsightsInstrumentationKey,

  /// Indicates the sampling rate of application insight agent, should be in range [0.0, 100.0]
  final pulumi.Input<double?>? appInsightsSamplingRate,

  /// Error when apply Monitoring Setting changes.
  final pulumi.Input<Error?>? error,

  /// Indicates whether enable the trace functionality, which will be deprecated since api version 2020-11-01-preview. Please leverage appInsightsInstrumentationKey to indicate if monitoringSettings enabled or not
  final pulumi.Input<bool?>? traceEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsInstrumentationKey': ?appInsightsInstrumentationKey,
      'appInsightsSamplingRate': ?appInsightsSamplingRate,
      'error': ?pulumi.Input.mapOptionalInputValue<Error, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
      'traceEnabled': ?traceEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInsightsInstrumentationKey: pulumi.decodeOptionalInput(
        map['appInsightsInstrumentationKey'],
        pulumi.decodeString,
      ),
      appInsightsSamplingRate: pulumi.decodeOptionalInput(
        map['appInsightsSamplingRate'],
        pulumi.decodeNumber,
      ),
      error: pulumi.decodeOptionalObjectInput(map['error'], Error.fromMap),
      traceEnabled: pulumi.decodeOptionalInput(
        map['traceEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
