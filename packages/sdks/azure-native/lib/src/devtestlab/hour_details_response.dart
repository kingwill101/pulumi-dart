// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of an hourly schedule.
class const HourDetailsResponse({
  /// Minutes of the hour the schedule will run.
  final pulumi.Input<int?>? minute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minute': ?minute};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minute: pulumi.decodeOptionalInput(map['minute'], pulumi.decodeInt),
    );
  }
}
