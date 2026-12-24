// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSupportedDatabaseFlagsSupportedDatabaseFlagIntegerRestrictions({
  /// The maximum value that can be specified, if applicable.
  required final pulumi.Input<String> maxValue,

  /// The minimum value that can be specified, if applicable.
  required final pulumi.Input<String> minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxValue': maxValue, 'minValue': minValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeInput(map['maxValue'], pulumi.decodeString),
      minValue: pulumi.decodeInput(map['minValue'], pulumi.decodeString),
    );
  }
}
