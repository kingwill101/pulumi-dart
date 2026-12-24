// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An MX record.
class const MxRecordResponse({
  /// The domain name of the mail host for this MX record.
  final pulumi.Input<String?>? exchange,

  /// The preference value for this MX record.
  final pulumi.Input<int?>? preference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exchange': ?exchange, 'preference': ?preference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exchange: pulumi.decodeOptionalInput(
        map['exchange'],
        pulumi.decodeString,
      ),
      preference: pulumi.decodeOptionalInput(
        map['preference'],
        pulumi.decodeInt,
      ),
    );
  }
}
