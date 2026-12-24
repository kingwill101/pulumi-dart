// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiOperationResponseRepresentationFormParameterExample({
  /// A long description for this example.
  final pulumi.Input<String?>? description,

  /// A URL that points to the literal example.
  final pulumi.Input<String?>? externalValue,

  /// The name of this example.
  required final pulumi.Input<String> name,

  /// A short description for this example.
  final pulumi.Input<String?>? summary,

  /// The example of the representation.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'externalValue': ?externalValue,
      'name': name,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      summary: pulumi.decodeOptionalInput(map['summary'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
