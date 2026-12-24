// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_notification_configuration_sns_configuration.dart';

class const ScheduledQueryNotificationConfiguration({
  /// Configuration block for details about the Amazon Simple Notification Service (SNS) configuration. See below.
  required final pulumi.Input<
    ScheduledQueryNotificationConfigurationSnsConfiguration
  >
  snsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snsConfiguration':
          pulumi.Input.mapInputValue<
            ScheduledQueryNotificationConfigurationSnsConfiguration,
            Map<String, dynamic>
          >(snsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snsConfiguration: pulumi.decodeObjectInput(
        map['snsConfiguration'],
        ScheduledQueryNotificationConfigurationSnsConfiguration.fromMap,
      ),
    );
  }
}
