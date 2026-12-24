// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorBatchRuleSetRuleActionModifyResponseHeader({
  /// The name of the response header.
  required final pulumi.Input<String> headerName,

  /// The value associated with the response header action.
  required final pulumi.Input<String> headerValue,

  /// The operator for this condition.
  required final pulumi.Input<String> operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': headerName,
      'headerValue': headerValue,
      'operator': operator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      headerValue: pulumi.decodeInput(map['headerValue'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
    );
  }
}
