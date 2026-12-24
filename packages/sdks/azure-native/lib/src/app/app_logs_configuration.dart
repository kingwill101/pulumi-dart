// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_configuration.dart';

/// Configuration of application logs
class const AppLogsConfiguration({
  /// Logs destination, can be 'log-analytics', 'azure-monitor' or 'none'
  final pulumi.Input<String?>? destination,

  /// Log Analytics configuration, must only be provided when destination is configured as 'log-analytics'
  final pulumi.Input<LogAnalyticsConfiguration?>? logAnalyticsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'logAnalyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogAnalyticsConfiguration,
            Map<String, dynamic>
          >(logAnalyticsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      logAnalyticsConfiguration: pulumi.decodeOptionalObjectInput(
        map['logAnalyticsConfiguration'],
        LogAnalyticsConfiguration.fromMap,
      ),
    );
  }
}
