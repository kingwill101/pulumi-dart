// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Control over the rate of notifications sent to this alert policy's notification channels.
class const NotificationRateLimit({
  /// Not more than one notification per period.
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
