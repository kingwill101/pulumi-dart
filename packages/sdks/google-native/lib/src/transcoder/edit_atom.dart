// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Edit atom.
class const EditAtom({
  /// End time in seconds for the atom, relative to the input file timeline. When `end_time_offset` is not specified, the `inputs` are used until the end of the atom.
  final pulumi.Input<String?>? endTimeOffset,

  /// List of Input.key values identifying files that should be used in this atom. The listed `inputs` must have the same timeline.
  final pulumi.Input<List<String>?>? inputs,

  /// A unique key for this atom. Must be specified when using advanced mapping.
  final pulumi.Input<String?>? key,

  /// Start time in seconds for the atom, relative to the input file timeline. The default is `0s`.
  final pulumi.Input<String?>? startTimeOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeOffset': ?endTimeOffset,
      'inputs': ?inputs,
      'key': ?key,
      'startTimeOffset': ?startTimeOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeOffset: pulumi.decodeOptionalInput(
        map['endTimeOffset'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      startTimeOffset: pulumi.decodeOptionalInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
