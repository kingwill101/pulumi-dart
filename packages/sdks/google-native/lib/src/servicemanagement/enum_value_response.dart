// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option_response.dart';

/// Enum value definition.
class const EnumValueResponse({
  /// Enum value name.
  required final pulumi.Input<String> name,

  /// Enum value number.
  required final pulumi.Input<int> number,

  /// Protocol buffer options.
  required final pulumi.Input<List<OptionResponse>> options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'number': number,
      'options':
          pulumi.Input.mapInputValue<
            List<OptionResponse>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<OptionResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      number: pulumi.decodeInput(map['number'], pulumi.decodeInt),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, OptionResponse.fromMap),
      ),
    );
  }
}
