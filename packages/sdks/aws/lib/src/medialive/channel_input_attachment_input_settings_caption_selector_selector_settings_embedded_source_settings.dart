// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsEmbeddedSourceSettings({
  /// When set to `upconvert`, 608 data is both passed through via the "608 compatibility bytes" fields of the 708 wrapper and translated into 708. 708 data present in the source content is discarded.
  final pulumi.Input<String?>? convert608To708,

  /// Set to `auto` to handle streams with intermittent or non-aligned SCTE-20 and Embedded captions.
  final pulumi.Input<String?>? scte20Detection,

  /// 608/708 channel number within the video track from which to extract captions. Unused for passthrough.
  final pulumi.Input<int?>? source608ChannelNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convert608To708': ?convert608To708,
      'scte20Detection': ?scte20Detection,
      'source608ChannelNumber': ?source608ChannelNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convert608To708: pulumi.decodeOptionalInput(
        map['convert608To708'],
        pulumi.decodeString,
      ),
      scte20Detection: pulumi.decodeOptionalInput(
        map['scte20Detection'],
        pulumi.decodeString,
      ),
      source608ChannelNumber: pulumi.decodeOptionalInput(
        map['source608ChannelNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
