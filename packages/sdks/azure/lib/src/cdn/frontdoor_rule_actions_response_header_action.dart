// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRuleActionsResponseHeaderAction({
  /// The action to be taken on the specified `headerName`. Possible values include `Append`, `Overwrite` or `Delete`.
  ///
  /// &gt; **Note:** `Append` causes the specified header to be added to the request with the specified value. If the header is already present, the value is appended to the existing header value using string concatenation. No delimiters are added. `Overwrite` causes specified header to be added to the request with the specified value. If the header is already present, the specified value overwrites the existing value. `Delete` causes the header to be deleted from the request.
  required final pulumi.Input<String> headerAction,

  /// The name of the header to modify.
  required final pulumi.Input<String> headerName,

  /// The value to append or overwrite.
  ///
  /// &gt; **Note:** `value` is required if the `headerAction` is set to `Append` or `Overwrite`.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerAction': headerAction,
      'headerName': headerName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerAction: pulumi.decodeInput(
        map['headerAction'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
