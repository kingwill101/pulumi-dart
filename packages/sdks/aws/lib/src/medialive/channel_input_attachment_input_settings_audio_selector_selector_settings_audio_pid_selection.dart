// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioPidSelection({
  /// PID from within a source.
  required final pulumi.Input<int> pid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pid': pid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(pid: pulumi.decodeInput(map['pid'], pulumi.decodeInt));
  }
}
