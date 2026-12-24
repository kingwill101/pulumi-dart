// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_notification_configuration.dart';

/// Input properties used for looking up and filtering SubscriberNotification resources.
class const SubscriberNotificationState({
  /// Specify the configuration using which you want to create the subscriber notification..
  final pulumi.Input<SubscriberNotificationConfiguration?>? configuration,

  /// (**Deprecated**) The subscriber endpoint to which exception messages are posted.
  final pulumi.Input<String?>? endpointId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The subscriber endpoint to which exception messages are posted.
  final pulumi.Input<String?>? subscriberEndpoint,

  /// The subscriber ID for the notification subscription.
  final pulumi.Input<String?>? subscriberId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberNotificationConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'endpointId': ?endpointId,
      'region': ?region,
      'subscriberEndpoint': ?subscriberEndpoint,
      'subscriberId': ?subscriberId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        SubscriberNotificationConfiguration.fromMap,
      ),
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subscriberEndpoint: pulumi.decodeOptionalInput(
        map['subscriberEndpoint'],
        pulumi.decodeString,
      ),
      subscriberId: pulumi.decodeOptionalInput(
        map['subscriberId'],
        pulumi.decodeString,
      ),
    );
  }
}
