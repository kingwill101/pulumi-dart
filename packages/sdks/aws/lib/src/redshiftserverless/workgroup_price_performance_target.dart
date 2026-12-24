// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkgroupPricePerformanceTarget({
  /// Whether to enable price-performance scaling.
  required final pulumi.Input<bool> enabled,

  /// The price-performance scaling level. Valid values are `1` (LOW_COST), `25` (ECONOMICAL), `50` (BALANCED), `75` (RESOURCEFUL), and `100` (HIGH_PERFORMANCE).
  final pulumi.Input<int?>? level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeInt),
    );
  }
}
