// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The mapping for the JobConfig.edit_list atoms with audio EditAtom.inputs.
class const AudioMappingResponse({
  /// The EditAtom.key that references the atom with audio inputs in the JobConfig.edit_list.
  required final pulumi.Input<String> atomKey,

  /// Audio volume control in dB. Negative values decrease volume, positive values increase. The default is 0.
  required final pulumi.Input<double> gainDb,

  /// The zero-based index of the channel in the input audio stream.
  required final pulumi.Input<int> inputChannel,

  /// The Input.key that identifies the input file.
  required final pulumi.Input<String> inputKey,

  /// The zero-based index of the track in the input file.
  required final pulumi.Input<int> inputTrack,

  /// The zero-based index of the channel in the output audio stream.
  required final pulumi.Input<int> outputChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atomKey': atomKey,
      'gainDb': gainDb,
      'inputChannel': inputChannel,
      'inputKey': inputKey,
      'inputTrack': inputTrack,
      'outputChannel': outputChannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atomKey: pulumi.decodeInput(map['atomKey'], pulumi.decodeString),
      gainDb: pulumi.decodeInput(map['gainDb'], pulumi.decodeNumber),
      inputChannel: pulumi.decodeInput(map['inputChannel'], pulumi.decodeInt),
      inputKey: pulumi.decodeInput(map['inputKey'], pulumi.decodeString),
      inputTrack: pulumi.decodeInput(map['inputTrack'], pulumi.decodeInt),
      outputChannel: pulumi.decodeInput(map['outputChannel'], pulumi.decodeInt),
    );
  }
}
