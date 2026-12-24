// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte20SourceSettings({
  /// When set to `upconvert`, 608 data is both passed through via the "608 compatibility bytes" fields of the 708 wrapper and translated into 708. 708 data present in the source content is discarded.
  final pulumi.Input<String?>? convert608To708,

  /// 608/708 channel number within the video track from which to extract captions. Unused for passthrough.
  final pulumi.Input<int?>? source608ChannelNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convert608To708': ?convert608To708,
      'source608ChannelNumber': ?source608ChannelNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convert608To708: pulumi.decodeOptionalInput(
        map['convert608To708'],
        pulumi.decodeString,
      ),
      source608ChannelNumber: pulumi.decodeOptionalInput(
        map['source608ChannelNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
