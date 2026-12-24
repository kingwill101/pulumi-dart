// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_analytics_configuration_properties_response.dart';

/// Parameters that define the configuration of traffic analytics.
class const TrafficAnalyticsPropertiesResponse({
  /// Parameters that define the configuration of traffic analytics.
  final pulumi.Input<TrafficAnalyticsConfigurationPropertiesResponse?>?
  networkWatcherFlowAnalyticsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkWatcherFlowAnalyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficAnalyticsConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(networkWatcherFlowAnalyticsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkWatcherFlowAnalyticsConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['networkWatcherFlowAnalyticsConfiguration'],
            TrafficAnalyticsConfigurationPropertiesResponse.fromMap,
          ),
    );
  }
}
