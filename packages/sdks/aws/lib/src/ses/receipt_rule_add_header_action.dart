// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleAddHeaderAction({
  /// Name of the header to add.
  required final pulumi.Input<String> headerName,

  /// Value of the header to add.
  required final pulumi.Input<String> headerValue,

  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': headerName,
      'headerValue': headerValue,
      'position': position,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      headerValue: pulumi.decodeInput(map['headerValue'], pulumi.decodeString),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
    );
  }
}
