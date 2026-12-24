// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerResponse({
  /// The time duration after key creation to rotate the key. It only applies to rotate. It will be in ISO 8601 duration format. Eg: 'P90D', 'P1Y'.
  final pulumi.Input<String?>? timeAfterCreate,

  /// The time duration before key expiring to rotate or notify. It will be in ISO 8601 duration format. Eg: 'P90D', 'P1Y'.
  final pulumi.Input<String?>? timeBeforeExpiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timeAfterCreate': ?timeAfterCreate,
      'timeBeforeExpiry': ?timeBeforeExpiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeAfterCreate: pulumi.decodeOptionalInput(
        map['timeAfterCreate'],
        pulumi.decodeString,
      ),
      timeBeforeExpiry: pulumi.decodeOptionalInput(
        map['timeBeforeExpiry'],
        pulumi.decodeString,
      ),
    );
  }
}
