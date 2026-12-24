// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolInstanceSplit({
  /// Specifies percent of the instance split to this Revision. This defaults to zero if unspecified.
  required final pulumi.Input<int> percent,

  /// Revision to which to assign this portion of instances, if split allocation is by revision.
  required final pulumi.Input<String> revision,

  /// The allocation type for this instance split. Possible values: ["INSTANCE_SPLIT_ALLOCATION_TYPE_LATEST", "INSTANCE_SPLIT_ALLOCATION_TYPE_REVISION"]
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': percent,
      'revision': revision,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
