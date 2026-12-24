// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'voice_connector_streaming_media_insights_configuration.dart';

/// {@template pulumi_chime_voice_connector_streaming_voice_connector_streaming_args_doc}
/// The set of arguments for VoiceConnectorStreaming.
/// {@endtemplate}
/// {@macro pulumi_chime_voice_connector_streaming_voice_connector_streaming_args_doc}
class const VoiceConnectorStreamingArgs({
  /// The retention period, in hours, for the Amazon Kinesis data.
  required final pulumi.Input<int> dataRetention,

  /// When true, media streaming to Amazon Kinesis is turned off. Default: `false`
  final pulumi.Input<bool?>? disabled,

  /// The media insights configuration. See `mediaInsightsConfiguration`.
  final pulumi.Input<VoiceConnectorStreamingMediaInsightsConfiguration?>?
  mediaInsightsConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The streaming notification targets. Valid Values: `EventBridge | SNS | SQS`
  final pulumi.Input<List<String>?>? streamingNotificationTargets,

  /// The Amazon Chime Voice Connector ID.
  required final pulumi.Input<String> voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataRetention': dataRetention,
      'disabled': ?disabled,
      'mediaInsightsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VoiceConnectorStreamingMediaInsightsConfiguration,
            Map<String, dynamic>
          >(mediaInsightsConfiguration, (value) => value.toMap()),
      'region': ?region,
      'streamingNotificationTargets': ?streamingNotificationTargets,
      'voiceConnectorId': voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRetention: pulumi.decodeInput(map['dataRetention'], pulumi.decodeInt),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      mediaInsightsConfiguration: pulumi.decodeOptionalObjectInput(
        map['mediaInsightsConfiguration'],
        VoiceConnectorStreamingMediaInsightsConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      streamingNotificationTargets: pulumi.decodeOptionalInput(
        map['streamingNotificationTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      voiceConnectorId: pulumi.decodeInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
