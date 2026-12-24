// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentSetParameterAction({
  /// Display name of the parameter.
  final pulumi.Input<String?>? parameter,

  /// The new JSON-encoded value of the parameter. A null value clears the parameter.
  final pulumi.Input<String?>? value,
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
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
