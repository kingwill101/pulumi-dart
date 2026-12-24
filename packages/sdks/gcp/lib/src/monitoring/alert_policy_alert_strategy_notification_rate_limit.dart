// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyAlertStrategyNotificationRateLimit({
  /// Not more than one notification per period.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example "60.5s".
  final pulumi.Input<String?>? period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'period': ?period};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
    );
  }
}
