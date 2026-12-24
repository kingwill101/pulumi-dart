// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option.dart';

/// Enum value definition.
class const EnumValue({
  /// Enum value name.
  final pulumi.Input<String?>? name,

  /// Enum value number.
  final pulumi.Input<int?>? number,

  /// Protocol buffer options.
  final pulumi.Input<List<Option>?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'number': ?number,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<Option>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) => pulumi.Input.encodeList<Option, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeInt),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, Option.fromMap),
      ),
    );
  }
}
