// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMxRecordRecord({
  /// The mail server responsible for the domain covered by the MX record.
  required final pulumi.Input<String> exchange,

  /// String representing the "preference” value of the MX records. Records with lower preference value take priority.
  required final pulumi.Input<String> preference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exchange': exchange, 'preference': preference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exchange: pulumi.decodeInput(map['exchange'], pulumi.decodeString),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeString),
    );
  }
}
