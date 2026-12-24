// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The mapping for the JobConfig.edit_list atoms with text EditAtom.inputs.
class const TextMappingResponse({
  /// The EditAtom.key that references atom with text inputs in the JobConfig.edit_list.
  required final pulumi.Input<String> atomKey,

  /// The Input.key that identifies the input file.
  required final pulumi.Input<String> inputKey,

  /// The zero-based index of the track in the input file.
  required final pulumi.Input<int> inputTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atomKey': atomKey,
      'inputKey': inputKey,
      'inputTrack': inputTrack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atomKey: pulumi.decodeInput(map['atomKey'], pulumi.decodeString),
      inputKey: pulumi.decodeInput(map['inputKey'], pulumi.decodeString),
      inputTrack: pulumi.decodeInput(map['inputTrack'], pulumi.decodeInt),
    );
  }
}
