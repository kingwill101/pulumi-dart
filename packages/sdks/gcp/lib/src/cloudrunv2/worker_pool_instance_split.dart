// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerPoolInstanceSplit({
  /// Specifies percent of the instance split to this Revision. This defaults to zero if unspecified.
  final pulumi.Input<int?>? percent,

  /// Revision to which to assign this portion of instances, if split allocation is by revision.
  final pulumi.Input<String?>? revision,

  /// The allocation type for this instance split.
  /// Possible values are: `INSTANCE_SPLIT_ALLOCATION_TYPE_LATEST`, `INSTANCE_SPLIT_ALLOCATION_TYPE_REVISION`.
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
