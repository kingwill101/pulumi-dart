// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionUrlMapPathMatcherRouteRuleMatchRuleHeaderMatchRangeMatch({
  /// The end of the range (exclusive).
  required final pulumi.Input<int> rangeEnd,

  /// The start of the range (inclusive).
  required final pulumi.Input<int> rangeStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rangeEnd': rangeEnd, 'rangeStart': rangeStart};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rangeEnd: pulumi.decodeInput(map['rangeEnd'], pulumi.decodeInt),
      rangeStart: pulumi.decodeInput(map['rangeStart'], pulumi.decodeInt),
    );
  }
}
