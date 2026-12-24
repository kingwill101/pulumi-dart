// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration values for periodic mode backup
class const ContinuousModeProperties({
  /// Enum to indicate type of Continuous backup mode
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
