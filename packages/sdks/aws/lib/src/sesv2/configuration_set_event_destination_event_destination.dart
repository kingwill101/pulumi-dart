// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_set_event_destination_event_destination_cloud_watch_destination.dart';
import 'configuration_set_event_destination_event_destination_event_bridge_destination.dart';
import 'configuration_set_event_destination_event_destination_kinesis_firehose_destination.dart';
import 'configuration_set_event_destination_event_destination_pinpoint_destination.dart';
import 'configuration_set_event_destination_event_destination_sns_destination.dart';

class const ConfigurationSetEventDestinationEventDestination({
  /// Object that defines an Amazon CloudWatch destination for email events. See `cloudWatchDestination` Block for details.
  final pulumi.Input<
    ConfigurationSetEventDestinationEventDestinationCloudWatchDestination?
  >?
  cloudWatchDestination,

  /// When the event destination is enabled, the specified event types are sent to the destinations. Default: `false`.
  final pulumi.Input<bool?>? enabled,

  /// Object that defines an Amazon EventBridge destination for email events. You can use Amazon EventBridge to send notifications when certain email events occur. See `eventBridgeDestination` Block for details.
  final pulumi.Input<
    ConfigurationSetEventDestinationEventDestinationEventBridgeDestination?
  >?
  eventBridgeDestination,

  /// Object that defines an Amazon Kinesis Data Firehose destination for email events. See `kinesisFirehoseDestination` Block for details.
  final pulumi.Input<
    ConfigurationSetEventDestinationEventDestinationKinesisFirehoseDestination?
  >?
  kinesisFirehoseDestination,

  /// An array that specifies which events the Amazon SES API v2 should send to the destinations. Valid values: `SEND`, `REJECT`, `BOUNCE`, `COMPLAINT`, `DELIVERY`, `OPEN`, `CLICK`, `RENDERING_FAILURE`, `DELIVERY_DELAY`, `SUBSCRIPTION`.
  required final pulumi.Input<List<String>> matchingEventTypes,

  /// Object that defines an AWS End User Messaging project destination for email events. See `pinpointDestination` Block for details.
  final pulumi.Input<
    ConfigurationSetEventDestinationEventDestinationPinpointDestination?
  >?
  pinpointDestination,

  /// Object that defines an Amazon SNS destination for email events. See `snsDestination` Block for details.
  final pulumi.Input<
    ConfigurationSetEventDestinationEventDestinationSnsDestination?
  >?
  snsDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchDestination':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetEventDestinationEventDestinationCloudWatchDestination,
            Map<String, dynamic>
          >(cloudWatchDestination, (value) => value.toMap()),
      'enabled': ?enabled,
      'eventBridgeDestination':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetEventDestinationEventDestinationEventBridgeDestination,
            Map<String, dynamic>
          >(eventBridgeDestination, (value) => value.toMap()),
      'kinesisFirehoseDestination':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetEventDestinationEventDestinationKinesisFirehoseDestination,
            Map<String, dynamic>
          >(kinesisFirehoseDestination, (value) => value.toMap()),
      'matchingEventTypes': matchingEventTypes,
      'pinpointDestination':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetEventDestinationEventDestinationPinpointDestination,
            Map<String, dynamic>
          >(pinpointDestination, (value) => value.toMap()),
      'snsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetEventDestinationEventDestinationSnsDestination,
            Map<String, dynamic>
          >(snsDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchDestination: pulumi.decodeOptionalObjectInput(
        map['cloudWatchDestination'],
        ConfigurationSetEventDestinationEventDestinationCloudWatchDestination
            .fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventBridgeDestination: pulumi.decodeOptionalObjectInput(
        map['eventBridgeDestination'],
        ConfigurationSetEventDestinationEventDestinationEventBridgeDestination
            .fromMap,
      ),
      kinesisFirehoseDestination: pulumi.decodeOptionalObjectInput(
        map['kinesisFirehoseDestination'],
        ConfigurationSetEventDestinationEventDestinationKinesisFirehoseDestination
            .fromMap,
      ),
      matchingEventTypes: pulumi.decodeInput(
        map['matchingEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pinpointDestination: pulumi.decodeOptionalObjectInput(
        map['pinpointDestination'],
        ConfigurationSetEventDestinationEventDestinationPinpointDestination
            .fromMap,
      ),
      snsDestination: pulumi.decodeOptionalObjectInput(
        map['snsDestination'],
        ConfigurationSetEventDestinationEventDestinationSnsDestination.fromMap,
      ),
    );
  }
}
