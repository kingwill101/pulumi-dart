// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents criteria for determining uptime in window-based SLIs.
class const WindowUptimeCriteria({
  /// Comparison operator used for uptime evaluation.
  required final pulumi.Input<dynamic> comparator,

  /// Threshold value used to determine uptime.
  required final pulumi.Input<double> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comparator': comparator, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparator: pulumi.decodeInput(map['comparator'], (value) => value),
      target: pulumi.decodeInput(map['target'], pulumi.decodeNumber),
    );
  }
}
