// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_udp_output_settings_container_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_udp_output_settings_destination.dart';
import 'channel_encoder_settings_output_group_output_output_settings_udp_output_settings_fec_output_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettings({
  /// UDP output buffering, in milliseconds.
  final pulumi.Input<int?>? bufferMsec,

  /// UDP container settings. See `udp_output_settings.container_settings` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsContainerSettings
  >
  containerSettings,

  /// Destination address and port number for RTP or UDP packets. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsDestination
  >
  destination,

  /// Settings for enabling and adjusting Forward Error Correction on UDP outputs. See `fecOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsFecOutputSettings?
  >?
  fecOutputSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferMsec': ?bufferMsec,
      'containerSettings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsContainerSettings,
            Map<String, dynamic>
          >(containerSettings, (value) => value.toMap()),
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'fecOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsFecOutputSettings,
            Map<String, dynamic>
          >(fecOutputSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferMsec: pulumi.decodeOptionalInput(
        map['bufferMsec'],
        pulumi.decodeInt,
      ),
      containerSettings: pulumi.decodeObjectInput(
        map['containerSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsContainerSettings
            .fromMap,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsDestination
            .fromMap,
      ),
      fecOutputSettings: pulumi.decodeOptionalObjectInput(
        map['fecOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsFecOutputSettings
            .fromMap,
      ),
    );
  }
}
