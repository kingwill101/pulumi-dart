// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional throttling information for the alert rule.
class const ThrottlingInformationResponse({
  /// The required duration (in ISO8601 format) to wait before notifying on the alert rule again. The time granularity must be in minutes and minimum value is 0 minutes
  final pulumi.Input<String?>? duration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': ?duration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
    );
  }
}
