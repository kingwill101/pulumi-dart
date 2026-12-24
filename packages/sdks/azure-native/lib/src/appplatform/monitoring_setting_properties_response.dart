// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_agent_versions_response.dart';
import 'error_response.dart';

/// Monitoring Setting properties payload
class const MonitoringSettingPropertiesResponse({
  /// Indicates the versions of application insight agent
  final pulumi.Input<ApplicationInsightsAgentVersionsResponse?>?
  appInsightsAgentVersions,

  /// Target application insight instrumentation key, null or whitespace include empty will disable monitoringSettings
  final pulumi.Input<String?>? appInsightsInstrumentationKey,

  /// Indicates the sampling rate of application insight agent, should be in range [0.0, 100.0]
  final pulumi.Input<double?>? appInsightsSamplingRate,

  /// Error when apply Monitoring Setting changes.
  final pulumi.Input<ErrorResponse?>? error,

  /// State of the Monitoring Setting.
  required final pulumi.Input<String> provisioningState,

  /// Indicates whether enable the trace functionality, which will be deprecated since api version 2020-11-01-preview. Please leverage appInsightsInstrumentationKey to indicate if monitoringSettings enabled or not
  final pulumi.Input<bool?>? traceEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsAgentVersions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsAgentVersionsResponse,
            Map<String, dynamic>
          >(appInsightsAgentVersions, (value) => value.toMap()),
      'appInsightsInstrumentationKey': ?appInsightsInstrumentationKey,
      'appInsightsSamplingRate': ?appInsightsSamplingRate,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'traceEnabled': ?traceEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInsightsAgentVersions: pulumi.decodeOptionalObjectInput(
        map['appInsightsAgentVersions'],
        ApplicationInsightsAgentVersionsResponse.fromMap,
      ),
      appInsightsInstrumentationKey: pulumi.decodeOptionalInput(
        map['appInsightsInstrumentationKey'],
        pulumi.decodeString,
      ),
      appInsightsSamplingRate: pulumi.decodeOptionalInput(
        map['appInsightsSamplingRate'],
        pulumi.decodeNumber,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      traceEnabled: pulumi.decodeOptionalInput(
        map['traceEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
