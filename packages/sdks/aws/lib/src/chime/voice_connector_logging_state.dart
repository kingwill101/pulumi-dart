// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VoiceConnectorLogging resources.
class const VoiceConnectorLoggingState({
  /// When true, enables logging of detailed media metrics for Voice Connectors to Amazon CloudWatch logs.
  final pulumi.Input<bool?>? enableMediaMetricLogs,

  /// When true, enables SIP message logs for sending to Amazon CloudWatch Logs.
  final pulumi.Input<bool?>? enableSipLogs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon Chime Voice Connector ID.
  final pulumi.Input<String?>? voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMediaMetricLogs': ?enableMediaMetricLogs,
      'enableSipLogs': ?enableSipLogs,
      'region': ?region,
      'voiceConnectorId': ?voiceConnectorId,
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
      voiceConnectorId: pulumi.decodeOptionalInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
