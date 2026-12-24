// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateConfigEditList({
  /// List of values identifying files that should be used in this atom.
  final pulumi.Input<List<String>?>? inputs,

  /// A unique key for this atom.
  final pulumi.Input<String?>? key,

  /// Start time in seconds for the atom, relative to the input file timeline.  The default is `0s`.
  final pulumi.Input<String?>? startTimeOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs': ?inputs,
      'key': ?key,
      'startTimeOffset': ?startTimeOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
