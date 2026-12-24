// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_caption_description_destination_settings_dvb_sub_destination_settings_font.dart';

class const ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettings({
  /// Justification of the caption text. When no explicit `xPosition` or `yPosition` is provided, `centered` places the captions at the bottom center of the output and `left` aligns captions to the bottom left. If `xPosition` and `yPosition` are given with the alignment parameter, the font is justified (left or centered) relative to those coordinates. Selecting `smart` justification left-justifies live subtitles and center-justifies pre-recorded subtitles. This option is not valid for source captions that are STL or 608/embedded. These source settings are already pre-defined by the caption stream.
  final pulumi.Input<String?>? alignment,

  /// Color of the rectangle behind the captions.
  final pulumi.Input<String?>? backgroundColor,

  /// Opacity of the background rectangle. 255 is opaque; 0 is transparent. Leaving this parameter blank is equivalent to setting it to 0 (transparent).
  final pulumi.Input<int?>? backgroundOpacity,

  /// External font file used for caption burn-in. File extension must be `ttf` or `tte`. Although you can select output fonts for many different types of input captions, embedded, STL, and teletext sources use a strict grid system; using external fonts with these caption sources could cause unexpected display of proportional fonts. See `font` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettingsFont?
  >?
  font,

  /// Color of the burned-in captions. This option is not valid for source captions that are STL, 608/embedded, or teletext. These source settings are already pre-defined by the caption stream.
  final pulumi.Input<String?>? fontColor,

  /// Opacity of the burned-in captions. 255 is opaque; 0 is transparent.
  final pulumi.Input<int?>? fontOpacity,

  /// Font resolution in DPI (dots per inch). Default is 96 dpi.
  final pulumi.Input<int?>? fontResolution,

  /// When set to `auto`, font size scales depending on the size of the output. A positive integer sets the exact font size in points.
  final pulumi.Input<String?>? fontSize,

  /// Font outline color. This option is not valid for source captions that are either 608/embedded or teletext. These source settings are already pre-defined by the caption stream.
  final pulumi.Input<String?>? outlineColor,

  /// Font outline size in pixels. This option is not valid for source captions that are either 608/embedded or teletext. These source settings are already pre-defined by the caption stream.
  final pulumi.Input<int?>? outlineSize,

  /// Color of the shadow cast by the captions.
  final pulumi.Input<String?>? shadowColor,

  /// Opacity of the shadow. 255 is opaque; 0 is transparent. Leaving this parameter blank is equivalent to setting it to 0 (transparent).
  final pulumi.Input<int?>? shadowOpacity,

  /// Horizontal offset, in pixels, of the shadow relative to the captions. A value of -2 results in a shadow offset 2 pixels to the left.
  final pulumi.Input<int?>? shadowXOffset,

  /// Vertical offset, in pixels, of the shadow relative to the captions. A value of -2 results in a shadow offset 2 pixels above the text.
  final pulumi.Input<int?>? shadowYOffset,

  /// Whether a fixed grid size is used to generate the output subtitles bitmap. Only applicable for Teletext inputs and DVB-Sub/Burn-in outputs.
  final pulumi.Input<String?>? teletextGridControl,

  /// Horizontal position, in pixels, of the caption relative to the left side of the output. A value of 10 results in the captions starting 10 pixels from the left of the output. If no explicit `xPosition` is provided, the horizontal caption position is determined by the alignment parameter. This option is not valid for source captions that are STL, 608/embedded, or teletext. These source settings are already pre-defined by the caption stream.
  final pulumi.Input<int?>? xPosition,

  /// Vertical position, in pixels, of the caption relative to the top of the output. A value of 10 results in the captions starting 10 pixels from the top of the output. If no explicit `yPosition` is provided, the caption is positioned towards the bottom of the output. This option is not valid for source captions that are STL, 608/embedded, or teletext. These source settings are already pre-defined by the caption stream.
  final pulumi.Input<int?>? yPosition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alignment': ?alignment,
      'backgroundColor': ?backgroundColor,
      'backgroundOpacity': ?backgroundOpacity,
      'font':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettingsFont,
            Map<String, dynamic>
          >(font, (value) => value.toMap()),
      'fontColor': ?fontColor,
      'fontOpacity': ?fontOpacity,
      'fontResolution': ?fontResolution,
      'fontSize': ?fontSize,
      'outlineColor': ?outlineColor,
      'outlineSize': ?outlineSize,
      'shadowColor': ?shadowColor,
      'shadowOpacity': ?shadowOpacity,
      'shadowXOffset': ?shadowXOffset,
      'shadowYOffset': ?shadowYOffset,
      'teletextGridControl': ?teletextGridControl,
      'xPosition': ?xPosition,
      'yPosition': ?yPosition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alignment: pulumi.decodeOptionalInput(
        map['alignment'],
        pulumi.decodeString,
      ),
      backgroundColor: pulumi.decodeOptionalInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
      backgroundOpacity: pulumi.decodeOptionalInput(
        map['backgroundOpacity'],
        pulumi.decodeInt,
      ),
      font: pulumi.decodeOptionalObjectInput(
        map['font'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettingsFont
            .fromMap,
      ),
      fontColor: pulumi.decodeOptionalInput(
        map['fontColor'],
        pulumi.decodeString,
      ),
      fontOpacity: pulumi.decodeOptionalInput(
        map['fontOpacity'],
        pulumi.decodeInt,
      ),
      fontResolution: pulumi.decodeOptionalInput(
        map['fontResolution'],
        pulumi.decodeInt,
      ),
      fontSize: pulumi.decodeOptionalInput(
        map['fontSize'],
        pulumi.decodeString,
      ),
      outlineColor: pulumi.decodeOptionalInput(
        map['outlineColor'],
        pulumi.decodeString,
      ),
      outlineSize: pulumi.decodeOptionalInput(
        map['outlineSize'],
        pulumi.decodeInt,
      ),
      shadowColor: pulumi.decodeOptionalInput(
        map['shadowColor'],
        pulumi.decodeString,
      ),
      shadowOpacity: pulumi.decodeOptionalInput(
        map['shadowOpacity'],
        pulumi.decodeInt,
      ),
      shadowXOffset: pulumi.decodeOptionalInput(
        map['shadowXOffset'],
        pulumi.decodeInt,
      ),
      shadowYOffset: pulumi.decodeOptionalInput(
        map['shadowYOffset'],
        pulumi.decodeInt,
      ),
      teletextGridControl: pulumi.decodeOptionalInput(
        map['teletextGridControl'],
        pulumi.decodeString,
      ),
      xPosition: pulumi.decodeOptionalInput(map['xPosition'], pulumi.decodeInt),
      yPosition: pulumi.decodeOptionalInput(map['yPosition'], pulumi.decodeInt),
    );
  }
}
