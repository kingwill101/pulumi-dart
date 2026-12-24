// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_operator.dart';

class const TagCondition({
  /// The tag key.
  required final pulumi.Input<String> key,

  /// How the tag is compared. Defaults to `equals`.
  final pulumi.Input<TagOperator?>? operator,

  /// The tag value. Required with `equals` and `notEquals`, and not allowed with `exists` and `notExists`.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'operator': ?pulumi.Input.mapOptionalInputValue<TagOperator, String>(
        operator,
        (value) => value.wireValue,
      ),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeEnumOptionalInput(
        map['operator'],
        TagOperator.fromValue,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
