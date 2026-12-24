// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTagsTimePeriod({
  /// Beginning of the time period.
  required final pulumi.Input<String> end,

  /// End of the time period.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
