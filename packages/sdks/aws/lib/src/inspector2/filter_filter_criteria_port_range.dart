// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilterFilterCriteriaPortRange({
  /// (Required) The beginning of the port range, inclusive.
  required final pulumi.Input<int> beginInclusive,

  /// (Required) The end of the port range, inclusive.
  required final pulumi.Input<int> endInclusive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'beginInclusive': beginInclusive,
      'endInclusive': endInclusive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      beginInclusive: pulumi.decodeInput(
        map['beginInclusive'],
        pulumi.decodeInt,
      ),
      endInclusive: pulumi.decodeInput(map['endInclusive'], pulumi.decodeInt),
    );
  }
}
