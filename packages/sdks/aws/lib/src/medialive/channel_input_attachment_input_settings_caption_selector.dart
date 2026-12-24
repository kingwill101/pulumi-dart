// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_caption_selector_selector_settings.dart';

class const ChannelInputAttachmentInputSettingsCaptionSelector({
  /// When specified, indicates the three-letter language code of the caption track to extract from the source.
  final pulumi.Input<String?>? languageCode,

  /// Name of the caption selector.
  required final pulumi.Input<String> name,

  /// Caption selector settings. See `caption_selector.selector_settings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettings?
  >?
  selectorSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageCode': ?languageCode,
      'name': name,
      'selectorSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettings,
            Map<String, dynamic>
          >(selectorSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selectorSettings: pulumi.decodeOptionalObjectInput(
        map['selectorSettings'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettings
            .fromMap,
      ),
    );
  }
}
