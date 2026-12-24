// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterLustreExportConfigStartTime({
  /// Hours of a day in 24 hour format. Must be greater than or equal to 0 and
  /// typically must be less than or equal to 23. An API may choose to allow the
  /// value "24:00:00" for scenarios like business closing time.
  final pulumi.Input<int?>? hours,

  /// Minutes of an hour. Must be greater than or equal to 0 and less than or
  /// equal to 59.
  final pulumi.Input<int?>? minutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hours': ?hours, 'minutes': ?minutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeOptionalInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeOptionalInput(map['minutes'], pulumi.decodeInt),
    );
  }
}
