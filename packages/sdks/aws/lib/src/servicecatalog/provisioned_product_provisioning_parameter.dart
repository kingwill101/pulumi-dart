// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProvisionedProductProvisioningParameter({
  /// Parameter key.
  required final pulumi.Input<String> key,

  /// Whether to ignore `value` and keep the previous parameter value. Ignored when initially provisioning a product.
  final pulumi.Input<bool?>? usePreviousValue,

  /// Parameter value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'usePreviousValue': ?usePreviousValue,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      usePreviousValue: pulumi.decodeOptionalInput(
        map['usePreviousValue'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
