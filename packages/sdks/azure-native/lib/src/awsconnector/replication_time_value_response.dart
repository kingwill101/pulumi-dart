// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ReplicationTimeValue
class const ReplicationTimeValueResponse({
  /// Contains an integer specifying time in minutes.   Valid value: 15
  final pulumi.Input<int?>? minutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minutes': ?minutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minutes: pulumi.decodeOptionalInput(map['minutes'], pulumi.decodeInt),
    );
  }
}
