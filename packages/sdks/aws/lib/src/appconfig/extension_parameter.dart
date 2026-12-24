// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExtensionParameter({
  /// Information about the parameter.
  final pulumi.Input<String?>? description,

  /// Parameter name.
  required final pulumi.Input<String> name,

  /// Whether a parameter value must be specified in the extension association.
  final pulumi.Input<bool?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'required': ?required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
    );
  }
}
