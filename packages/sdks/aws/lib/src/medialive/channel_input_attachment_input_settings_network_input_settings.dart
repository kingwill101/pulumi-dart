// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_network_input_settings_hls_input_settings.dart';

class const ChannelInputAttachmentInputSettingsNetworkInputSettings({
  /// HLS input settings when the URI is for an HLS manifest. See `hlsInputSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsNetworkInputSettingsHlsInputSettings?
  >?
  hlsInputSettings,

  /// Check HTTPS server certificates.
  final pulumi.Input<String?>? serverValidation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hlsInputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsNetworkInputSettingsHlsInputSettings,
            Map<String, dynamic>
          >(hlsInputSettings, (value) => value.toMap()),
      'serverValidation': ?serverValidation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hlsInputSettings: pulumi.decodeOptionalObjectInput(
        map['hlsInputSettings'],
        ChannelInputAttachmentInputSettingsNetworkInputSettingsHlsInputSettings
            .fromMap,
      ),
      serverValidation: pulumi.decodeOptionalInput(
        map['serverValidation'],
        pulumi.decodeString,
      ),
    );
  }
}
