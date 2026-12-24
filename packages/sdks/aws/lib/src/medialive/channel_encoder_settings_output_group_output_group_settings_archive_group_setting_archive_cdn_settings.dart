// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_archive_group_setting_archive_cdn_settings_archive_s3_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettings({
  /// Archive S3 settings. See `archiveS3Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettingsArchiveS3Settings?
  >?
  archiveS3Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveS3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettingsArchiveS3Settings,
            Map<String, dynamic>
          >(archiveS3Settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveS3Settings: pulumi.decodeOptionalObjectInput(
        map['archiveS3Settings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettingsArchiveS3Settings
            .fromMap,
      ),
    );
  }
}
