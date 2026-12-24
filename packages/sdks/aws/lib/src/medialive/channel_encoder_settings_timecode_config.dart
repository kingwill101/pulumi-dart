// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsTimecodeConfig({
  /// Source for the timecode associated with the event outputs.
  required final pulumi.Input<String> source,

  /// Threshold, in frames, beyond which output timecode is resynchronized to the input timecode.
  final pulumi.Input<int?>? syncThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': source, 'syncThreshold': ?syncThreshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      syncThreshold: pulumi.decodeOptionalInput(
        map['syncThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
