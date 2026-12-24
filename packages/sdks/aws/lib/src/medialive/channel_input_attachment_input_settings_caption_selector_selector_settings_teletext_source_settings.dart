// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_caption_selector_selector_settings_teletext_source_settings_output_rectangle.dart';

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettings({
  /// Region where TTML style captions are displayed. See `outputRectangle` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettingsOutputRectangle?
  >?
  outputRectangle,

  /// Teletext page number within the data stream from which to extract captions. Range of 0x100 (256) to 0x8FF (2303), specified as a hexadecimal string with no `0x` prefix. Unused for passthrough.
  final pulumi.Input<String?>? pageNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outputRectangle':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettingsOutputRectangle,
            Map<String, dynamic>
          >(outputRectangle, (value) => value.toMap()),
      'pageNumber': ?pageNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputRectangle: pulumi.decodeOptionalObjectInput(
        map['outputRectangle'],
        ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsTeletextSourceSettingsOutputRectangle
            .fromMap,
      ),
      pageNumber: pulumi.decodeOptionalInput(
        map['pageNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
