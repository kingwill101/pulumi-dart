// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_archive_group_setting_archive_cdn_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_archive_group_setting_destination.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSetting({
  /// Parameters that control the interactions with the CDN. See `archiveCdnSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettings?
  >?
  archiveCdnSettings,

  /// Directory and base filename where archive files are written. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingDestination
  >
  destination,

  /// Number of seconds to write to an archive file before closing and starting a new one.
  final pulumi.Input<int?>? rolloverInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveCdnSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettings,
            Map<String, dynamic>
          >(archiveCdnSettings, (value) => value.toMap()),
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'rolloverInterval': ?rolloverInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveCdnSettings: pulumi.decodeOptionalObjectInput(
        map['archiveCdnSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingArchiveCdnSettings
            .fromMap,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSettingDestination
            .fromMap,
      ),
      rolloverInterval: pulumi.decodeOptionalInput(
        map['rolloverInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
