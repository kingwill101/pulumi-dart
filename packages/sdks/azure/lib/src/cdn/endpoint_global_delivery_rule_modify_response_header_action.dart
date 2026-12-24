// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGlobalDeliveryRuleModifyResponseHeaderAction({
  /// Action to be executed on a header value. Valid values are `Append`, `Delete` and `Overwrite`.
  required final pulumi.Input<String> action,

  /// The header name.
  required final pulumi.Input<String> name,

  /// The value of the header. Only needed when `action` is set to `Append` or `overwrite`.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'name': name, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
