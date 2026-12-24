// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMappingInputChannelLevel({
  /// Remixing value, from -60 to 6 decibels.
  required final pulumi.Input<int> gain,

  /// Index of the input channel used as a source.
  required final pulumi.Input<int> inputChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gain': gain, 'inputChannel': inputChannel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gain: pulumi.decodeInput(map['gain'], pulumi.decodeInt),
      inputChannel: pulumi.decodeInput(map['inputChannel'], pulumi.decodeInt),
    );
  }
}
