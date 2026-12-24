// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SoftwareUpdateConfigurationScheduleMonthlyOccurrence({
  /// Day of the occurrence. Must be one of `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`.
  required final pulumi.Input<String> day,

  /// Occurrence of the week within the month. Must be between `1` and `4`. `-1` for last week within the month.
  required final pulumi.Input<int> occurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'occurrence': occurrence};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      occurrence: pulumi.decodeInput(map['occurrence'], pulumi.decodeInt),
    );
  }
}
