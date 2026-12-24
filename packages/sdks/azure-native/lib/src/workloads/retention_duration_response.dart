// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Retention duration.
class const RetentionDurationResponse({
  /// Count of duration types. Retention duration is obtained by the counting the duration type Count times.
  /// For example, when Count = 3 and DurationType = Weeks, retention duration will be three weeks.
  final pulumi.Input<int?>? count,

  /// Retention duration type of retention policy.
  final pulumi.Input<String?>? durationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'durationType': ?durationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      durationType: pulumi.decodeOptionalInput(
        map['durationType'],
        pulumi.decodeString,
      ),
    );
  }
}
