// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_destination_cloudwatch_destination.dart';
import 'event_destination_kinesis_destination.dart';
import 'event_destination_sns_destination.dart';

/// Input properties used for looking up and filtering EventDestination resources.
class const EventDestinationState({
  /// SES event destination ARN.
  final pulumi.Input<String?>? arn,

  /// CloudWatch destination for the events
  final pulumi.Input<List<EventDestinationCloudwatchDestination>?>?
  cloudwatchDestinations,

  /// Name of the configuration set
  final pulumi.Input<String?>? configurationSetName,

  /// If true, the event destination will be enabled
  final pulumi.Input<bool?>? enabled,

  /// Send the events to a kinesis firehose destination
  final pulumi.Input<EventDestinationKinesisDestination?>? kinesisDestination,

  /// List of matching types. May be any of `"send"`, `"reject"`, `"bounce"`, `"complaint"`, `"delivery"`, `"open"`, `"click"`, or `"renderingFailure"`.
  final pulumi.Input<List<String>?>? matchingTypes,

  /// Name of the event destination
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Send the events to an SNS Topic destination
  ///
  /// &gt; **NOTE:** You can specify `"cloudwatchDestination"` or `"kinesisDestination"` but not both
  final pulumi.Input<EventDestinationSnsDestination?>? snsDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloudwatchDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventDestinationCloudwatchDestination>,
            List<Map<String, dynamic>>
          >(
            cloudwatchDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  EventDestinationCloudwatchDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationSetName': ?configurationSetName,
      'enabled': ?enabled,
      'kinesisDestination':
          ?pulumi.Input.mapOptionalInputValue<
            EventDestinationKinesisDestination,
            Map<String, dynamic>
          >(kinesisDestination, (value) => value.toMap()),
      'matchingTypes': ?matchingTypes,
      'name': ?name,
      'region': ?region,
      'snsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            EventDestinationSnsDestination,
            Map<String, dynamic>
          >(snsDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloudwatchDestinations: pulumi.decodeOptionalInput(
        map['cloudwatchDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          EventDestinationCloudwatchDestination.fromMap,
        ),
      ),
      configurationSetName: pulumi.decodeOptionalInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      kinesisDestination: pulumi.decodeOptionalObjectInput(
        map['kinesisDestination'],
        EventDestinationKinesisDestination.fromMap,
      ),
      matchingTypes: pulumi.decodeOptionalInput(
        map['matchingTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snsDestination: pulumi.decodeOptionalObjectInput(
        map['snsDestination'],
        EventDestinationSnsDestination.fromMap,
      ),
    );
  }
}
