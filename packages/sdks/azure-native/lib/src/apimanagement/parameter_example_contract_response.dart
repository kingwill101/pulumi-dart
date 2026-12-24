// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameter example.
class const ParameterExampleContractResponse({
  /// Long description for the example
  final pulumi.Input<String?>? description,

  /// A URL that points to the literal example
  final pulumi.Input<String?>? externalValue,

  /// Short description for the example
  final pulumi.Input<String?>? summary,

  /// Example value. May be a primitive value, or an object.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'externalValue': ?externalValue,
      'summary': ?summary,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      externalValue: pulumi.decodeOptionalInput(
        map['externalValue'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeOptionalInput(map['summary'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
