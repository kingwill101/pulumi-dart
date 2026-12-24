// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chime_voice_connector_logging_voice_connector_logging_args_doc}
/// The set of arguments for VoiceConnectorLogging.
/// {@endtemplate}
/// {@macro pulumi_chime_voice_connector_logging_voice_connector_logging_args_doc}
class const VoiceConnectorLoggingArgs({
  /// When true, enables logging of detailed media metrics for Voice Connectors to Amazon CloudWatch logs.
  final pulumi.Input<bool?>? enableMediaMetricLogs,

  /// When true, enables SIP message logs for sending to Amazon CloudWatch Logs.
  final pulumi.Input<bool?>? enableSipLogs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon Chime Voice Connector ID.
  required final pulumi.Input<String> voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMediaMetricLogs': ?enableMediaMetricLogs,
      'enableSipLogs': ?enableSipLogs,
      'region': ?region,
      'voiceConnectorId': voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMediaMetricLogs: pulumi.decodeOptionalInput(
        map['enableMediaMetricLogs'],
        pulumi.decodeBool,
      ),
      enableSipLogs: pulumi.decodeOptionalInput(
        map['enableSipLogs'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      voiceConnectorId: pulumi.decodeInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
