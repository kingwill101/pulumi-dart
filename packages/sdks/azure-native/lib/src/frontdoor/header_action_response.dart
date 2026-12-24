// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An action that can manipulate an http header.
class const HeaderActionResponse({
  /// Which type of manipulation to apply to the header.
  required final pulumi.Input<String> headerActionType,

  /// The name of the header this action will apply to.
  required final pulumi.Input<String> headerName,

  /// The value to update the given header name with. This value is not used if the actionType is Delete.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerActionType': headerActionType,
      'headerName': headerName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerActionType: pulumi.decodeInput(
        map['headerActionType'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
