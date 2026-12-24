// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Edit atom.
class const EditAtomResponse({
  /// End time in seconds for the atom, relative to the input file timeline. When `end_time_offset` is not specified, the `inputs` are used until the end of the atom.
  required final pulumi.Input<String> endTimeOffset,

  /// List of Input.key values identifying files that should be used in this atom. The listed `inputs` must have the same timeline.
  required final pulumi.Input<List<String>> inputs,

  /// A unique key for this atom. Must be specified when using advanced mapping.
  required final pulumi.Input<String> key,

  /// Start time in seconds for the atom, relative to the input file timeline. The default is `0s`.
  required final pulumi.Input<String> startTimeOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeOffset': endTimeOffset,
      'inputs': inputs,
      'key': key,
      'startTimeOffset': startTimeOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeOffset: pulumi.decodeInput(
        map['endTimeOffset'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      startTimeOffset: pulumi.decodeInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
