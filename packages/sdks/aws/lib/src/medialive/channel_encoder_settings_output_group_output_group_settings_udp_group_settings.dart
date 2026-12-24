// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsUdpGroupSettings({
  /// Behavior of last resort when input video is lost.
  final pulumi.Input<String?>? inputLossAction,

  /// ID3 frame that has the timecode.
  final pulumi.Input<String?>? timedMetadataId3Frame,

  /// Timed metadata interval, in seconds.
  final pulumi.Input<int?>? timedMetadataId3Period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputLossAction': ?inputLossAction,
      'timedMetadataId3Frame': ?timedMetadataId3Frame,
      'timedMetadataId3Period': ?timedMetadataId3Period,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputLossAction: pulumi.decodeOptionalInput(
        map['inputLossAction'],
        pulumi.decodeString,
      ),
      timedMetadataId3Frame: pulumi.decodeOptionalInput(
        map['timedMetadataId3Frame'],
        pulumi.decodeString,
      ),
      timedMetadataId3Period: pulumi.decodeOptionalInput(
        map['timedMetadataId3Period'],
        pulumi.decodeInt,
      ),
    );
  }
}
