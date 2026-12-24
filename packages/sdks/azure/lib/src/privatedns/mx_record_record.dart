// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MxRecordRecord({
  /// The FQDN of the exchange to MX record points to.
  required final pulumi.Input<String> exchange,

  /// The preference of the MX record.
  required final pulumi.Input<int> preference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exchange': exchange, 'preference': preference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exchange: pulumi.decodeInput(map['exchange'], pulumi.decodeString),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeInt),
    );
  }
}
