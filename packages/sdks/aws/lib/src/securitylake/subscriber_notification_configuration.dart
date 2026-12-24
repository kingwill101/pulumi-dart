// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_notification_configuration_https_notification_configuration.dart';

class const SubscriberNotificationConfiguration({
  /// The configurations for HTTPS subscriber notification.
  final pulumi.Input<
    SubscriberNotificationConfigurationHttpsNotificationConfiguration?
  >?
  httpsNotificationConfiguration,

  /// The configurations for SQS subscriber notification.
  /// There are no parameters within `sqsNotificationConfiguration`.
  final pulumi.Input<Map<String, dynamic>?>? sqsNotificationConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpsNotificationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberNotificationConfigurationHttpsNotificationConfiguration,
            Map<String, dynamic>
          >(httpsNotificationConfiguration, (value) => value.toMap()),
      'sqsNotificationConfiguration': ?sqsNotificationConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpsNotificationConfiguration: pulumi.decodeOptionalObjectInput(
        map['httpsNotificationConfiguration'],
        SubscriberNotificationConfigurationHttpsNotificationConfiguration
            .fromMap,
      ),
      sqsNotificationConfiguration: pulumi.decodeOptionalInput(
        map['sqsNotificationConfiguration'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
