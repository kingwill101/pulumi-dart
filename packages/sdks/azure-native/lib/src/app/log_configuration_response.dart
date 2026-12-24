// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_configuration_response.dart';

/// Log Configurations
class const LogConfigurationResponse({
  /// Application Insights Configuration
  final pulumi.Input<ApplicationInsightsConfigurationResponse?>?
  applicationInsightsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsConfigurationResponse,
            Map<String, dynamic>
          >(applicationInsightsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsConfiguration: pulumi.decodeOptionalObjectInput(
        map['applicationInsightsConfiguration'],
        ApplicationInsightsConfigurationResponse.fromMap,
      ),
    );
  }
}
