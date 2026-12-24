// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_hls_cdn_setting_hls_akamai_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_hls_cdn_setting_hls_basic_put_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_hls_cdn_setting_hls_media_store_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_hls_cdn_setting_hls_s3_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_hls_cdn_setting_hls_webdav_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSetting({
  /// Akamai settings. See `hlsAkamaiSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsAkamaiSettings?
  >?
  hlsAkamaiSettings,

  /// Basic put settings. See `hlsBasicPutSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsBasicPutSettings?
  >?
  hlsBasicPutSettings,

  /// Media store settings. See `hlsMediaStoreSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsMediaStoreSettings?
  >?
  hlsMediaStoreSettings,

  /// S3 settings. See `hlsS3Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsS3Settings?
  >?
  hlsS3Settings,

  /// WebDAV settings. See `hlsWebdavSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsWebdavSettings?
  >?
  hlsWebdavSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hlsAkamaiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsAkamaiSettings,
            Map<String, dynamic>
          >(hlsAkamaiSettings, (value) => value.toMap()),
      'hlsBasicPutSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsBasicPutSettings,
            Map<String, dynamic>
          >(hlsBasicPutSettings, (value) => value.toMap()),
      'hlsMediaStoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsMediaStoreSettings,
            Map<String, dynamic>
          >(hlsMediaStoreSettings, (value) => value.toMap()),
      'hlsS3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsS3Settings,
            Map<String, dynamic>
          >(hlsS3Settings, (value) => value.toMap()),
      'hlsWebdavSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsWebdavSettings,
            Map<String, dynamic>
          >(hlsWebdavSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hlsAkamaiSettings: pulumi.decodeOptionalObjectInput(
        map['hlsAkamaiSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsAkamaiSettings
            .fromMap,
      ),
      hlsBasicPutSettings: pulumi.decodeOptionalObjectInput(
        map['hlsBasicPutSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsBasicPutSettings
            .fromMap,
      ),
      hlsMediaStoreSettings: pulumi.decodeOptionalObjectInput(
        map['hlsMediaStoreSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsMediaStoreSettings
            .fromMap,
      ),
      hlsS3Settings: pulumi.decodeOptionalObjectInput(
        map['hlsS3Settings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsS3Settings
            .fromMap,
      ),
      hlsWebdavSettings: pulumi.decodeOptionalObjectInput(
        map['hlsWebdavSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsWebdavSettings
            .fromMap,
      ),
    );
  }
}
