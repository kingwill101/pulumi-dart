// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_caption_selector_selector_settings_ancillary_source_settings.dart';
import 'channel_input_attachment_input_settings_caption_selector_selector_settings_dvb_sub_source_settings.dart';
import 'channel_input_attachment_input_settings_caption_selector_selector_settings_embedded_source_settings.dart';
import 'channel_input_attachment_input_settings_caption_selector_selector_settings_scte20_source_settings.dart';
import 'channel_input_attachment_input_settings_caption_selector_selector_settings_scte27_source_settings.dart';
import 'channel_input_attachment_input_settings_caption_selector_selector_settings_teletext_source_settings.dart';

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettings({
  /// Ancillary source settings. See `ancillarySourceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsAncillarySourceSettings?
  >?
  ancillarySourceSettings,

  /// ARIB source settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? aribSourceSettings,

  /// DVB Sub source settings. See `dvbSubSourceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsDvbSubSourceSettings?
  >?
  dvbSubSourceSettings,

  /// Embedded source settings. See `embeddedSourceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsEmbeddedSourceSettings?
  >?
  embeddedSourceSettings,

  /// SCTE-20 source settings. See `scte20SourceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte20SourceSettings?
  >?
  scte20SourceSettings,

  /// SCTE-27 source settings. See `scte27SourceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte27SourceSettings?
  >?
  scte27SourceSettings,

  /// Teletext source settings. See `teletextSourceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettings?
  >?
  teletextSourceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ancillarySourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsAncillarySourceSettings,
            Map<String, dynamic>
          >(ancillarySourceSettings, (value) => value.toMap()),
      'aribSourceSettings': ?aribSourceSettings,
      'dvbSubSourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsDvbSubSourceSettings,
            Map<String, dynamic>
          >(dvbSubSourceSettings, (value) => value.toMap()),
      'embeddedSourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsEmbeddedSourceSettings,
            Map<String, dynamic>
          >(embeddedSourceSettings, (value) => value.toMap()),
      'scte20SourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte20SourceSettings,
            Map<String, dynamic>
          >(scte20SourceSettings, (value) => value.toMap()),
      'scte27SourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte27SourceSettings,
            Map<String, dynamic>
          >(scte27SourceSettings, (value) => value.toMap()),
      'teletextSourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettings,
            Map<String, dynamic>
          >(teletextSourceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ancillarySourceSettings: pulumi.decodeOptionalObjectInput(
        map['ancillarySourceSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsAncillarySourceSettings
            .fromMap,
      ),
      aribSourceSettings: pulumi.decodeOptionalInput(
        map['aribSourceSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      dvbSubSourceSettings: pulumi.decodeOptionalObjectInput(
        map['dvbSubSourceSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsDvbSubSourceSettings
            .fromMap,
      ),
      embeddedSourceSettings: pulumi.decodeOptionalObjectInput(
        map['embeddedSourceSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsEmbeddedSourceSettings
            .fromMap,
      ),
      scte20SourceSettings: pulumi.decodeOptionalObjectInput(
        map['scte20SourceSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte20SourceSettings
            .fromMap,
      ),
      scte27SourceSettings: pulumi.decodeOptionalObjectInput(
        map['scte27SourceSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte27SourceSettings
            .fromMap,
      ),
      teletextSourceSettings: pulumi.decodeOptionalObjectInput(
        map['teletextSourceSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettings
            .fromMap,
      ),
    );
  }
}
