// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperties({
  /// Whether to treat a row in a table as uniquely identified by the columns in a join key. This is used by Amazon QuickSight to optimize query performance.
  final pulumi.Input<bool?>? uniqueKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uniqueKey': ?uniqueKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uniqueKey: pulumi.decodeOptionalInput(
        map['uniqueKey'],
        pulumi.decodeBool,
      ),
    );
  }
}
