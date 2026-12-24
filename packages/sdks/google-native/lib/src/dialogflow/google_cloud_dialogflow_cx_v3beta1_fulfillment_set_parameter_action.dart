// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Setting a parameter value.
class const GoogleCloudDialogflowCxV3beta1FulfillmentSetParameterAction({
  /// Display name of the parameter.
  final pulumi.Input<String?>? parameter,

  /// The new value of the parameter. A null value clears the parameter.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameter': ?parameter, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameter: pulumi.decodeOptionalInput(
        map['parameter'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
