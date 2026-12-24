// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioTrackSelectionTrack({
  /// 1-based integer value that maps to a specific audio track.
  required final pulumi.Input<int> track,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'track': track};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(track: pulumi.decodeInput(map['track'], pulumi.decodeInt));
  }
}
