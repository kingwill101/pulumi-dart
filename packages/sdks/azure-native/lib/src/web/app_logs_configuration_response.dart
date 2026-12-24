// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_configuration_response.dart';

class const AppLogsConfigurationResponse({
  final pulumi.Input<String?>? destination,
  final pulumi.Input<LogAnalyticsConfigurationResponse?>?
  logAnalyticsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'logAnalyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogAnalyticsConfigurationResponse,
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
        LogAnalyticsConfigurationResponse.fromMap,
      ),
    );
  }
}
