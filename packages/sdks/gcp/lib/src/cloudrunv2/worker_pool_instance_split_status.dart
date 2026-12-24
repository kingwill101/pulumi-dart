// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerPoolInstanceSplitStatus({
  /// (Output)
  /// Specifies percent of the instance split to this Revision.
  final pulumi.Input<int?>? percent,

  /// (Output)
  /// Revision to which this instance split is assigned.
  final pulumi.Input<String?>? revision,

  /// (Output)
  /// The allocation type for this instance split.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': ?percent,
      'revision': ?revision,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
