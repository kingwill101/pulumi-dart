// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_configuration.dart';

/// Log Configurations
class const LogConfiguration({
  /// Application Insights Configuration
  final pulumi.Input<ApplicationInsightsConfiguration?>?
  applicationInsightsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsConfiguration,
            Map<String, dynamic>
          >(applicationInsightsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsConfiguration: pulumi.decodeOptionalObjectInput(
        map['applicationInsightsConfiguration'],
        ApplicationInsightsConfiguration.fromMap,
      ),
    );
  }
}
