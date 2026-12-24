// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_rtmp_output_settings_destination.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettings({
  /// Whether to allow self-signed or verified RTMP certificates.
  final pulumi.Input<String?>? certificateMode,

  /// Number of seconds to wait before retrying a connection to the Flash Media Server if the connection is lost.
  final pulumi.Input<int?>? connectionRetryInterval,

  /// RTMP endpoint excluding the stream name. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettingsDestination
  >
  destination,

  /// Number of retry attempts.
  final pulumi.Input<int?>? numRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMode': ?certificateMode,
      'connectionRetryInterval': ?connectionRetryInterval,
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettingsDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'numRetries': ?numRetries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMode: pulumi.decodeOptionalInput(
        map['certificateMode'],
        pulumi.decodeString,
      ),
      connectionRetryInterval: pulumi.decodeOptionalInput(
        map['connectionRetryInterval'],
        pulumi.decodeInt,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettingsDestination
            .fromMap,
      ),
      numRetries: pulumi.decodeOptionalInput(
        map['numRetries'],
        pulumi.decodeInt,
      ),
    );
  }
}
