// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smsvoicev2_event_destination_cloudwatch_logs_destination.dart';
import 'smsvoicev2_event_destination_kinesis_firehose_destination.dart';
import 'smsvoicev2_event_destination_sns_destination.dart';

/// {@template pulumi_pinpoint_smsvoicev2_event_destination_smsvoicev2_event_destination_args_doc}
/// The set of arguments for Smsvoicev2EventDestination.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_smsvoicev2_event_destination_smsvoicev2_event_destination_args_doc}
class const Smsvoicev2EventDestinationArgs({
  /// Send events to Amazon CloudWatch Logs. Exactly one of `cloudwatchLogsDestination`, `kinesisFirehoseDestination`, or `snsDestination` must be configured. See `cloudwatchLogsDestination` Block for details.
  final pulumi.Input<Smsvoicev2EventDestinationCloudwatchLogsDestination?>?
  cloudwatchLogsDestination,

  /// Name of the configuration set this event destination belongs to. Changing this forces a new resource.
  required final pulumi.Input<String> configurationSetName,

  /// Whether the event destination is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Name of the event destination. Changing this forces a new resource.
  required final pulumi.Input<String> eventDestinationName,

  /// Send events to Amazon Data Firehose. Exactly one of `cloudwatchLogsDestination`, `kinesisFirehoseDestination`, or `snsDestination` must be configured. See `kinesisFirehoseDestination` Block for details.
  final pulumi.Input<Smsvoicev2EventDestinationKinesisFirehoseDestination?>?
  kinesisFirehoseDestination,

  /// Event types for which the destination receives records. See the [AWS API reference](https://docs.aws.amazon.com/pinpoint/latest/apireference_smsvoicev2/API_CreateEventDestination.html#pinpoint-CreateEventDestination-request-MatchingEventTypes) for valid values.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<String>> matchingEventTypes,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Send events to Amazon SNS. Exactly one of `cloudwatchLogsDestination`, `kinesisFirehoseDestination`, or `snsDestination` must be configured. See `snsDestination` Block for details.
  final pulumi.Input<Smsvoicev2EventDestinationSnsDestination?>? snsDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            Smsvoicev2EventDestinationCloudwatchLogsDestination,
            Map<String, dynamic>
          >(cloudwatchLogsDestination, (value) => value.toMap()),
      'configurationSetName': configurationSetName,
      'enabled': ?enabled,
      'eventDestinationName': eventDestinationName,
      'kinesisFirehoseDestination':
          ?pulumi.Input.mapOptionalInputValue<
            Smsvoicev2EventDestinationKinesisFirehoseDestination,
            Map<String, dynamic>
          >(kinesisFirehoseDestination, (value) => value.toMap()),
      'matchingEventTypes': matchingEventTypes,
      'region': ?region,
      'snsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            Smsvoicev2EventDestinationSnsDestination,
            Map<String, dynamic>
          >(snsDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogsDestination: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogsDestination'],
        Smsvoicev2EventDestinationCloudwatchLogsDestination.fromMap,
      ),
      configurationSetName: pulumi.decodeInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventDestinationName: pulumi.decodeInput(
        map['eventDestinationName'],
        pulumi.decodeString,
      ),
      kinesisFirehoseDestination: pulumi.decodeOptionalObjectInput(
        map['kinesisFirehoseDestination'],
        Smsvoicev2EventDestinationKinesisFirehoseDestination.fromMap,
      ),
      matchingEventTypes: pulumi.decodeInput(
        map['matchingEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snsDestination: pulumi.decodeOptionalObjectInput(
        map['snsDestination'],
        Smsvoicev2EventDestinationSnsDestination.fromMap,
      ),
    );
  }
}
