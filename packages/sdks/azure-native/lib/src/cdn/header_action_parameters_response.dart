// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for the request header action.
class const HeaderActionParametersResponse({
  /// Action to perform
  required final pulumi.Input<String> headerAction,

  /// Name of the header to modify
  required final pulumi.Input<String> headerName,

  /// Expected value is 'DeliveryRuleHeaderActionParameters'.
  required final pulumi.Input<String> typeName,

  /// Value for the specified action
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerAction': headerAction,
      'headerName': headerName,
      'typeName': typeName,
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
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
