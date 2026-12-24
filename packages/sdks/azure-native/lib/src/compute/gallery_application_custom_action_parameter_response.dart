// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a parameter that can be passed to a custom action of a Gallery Application Version.
class const GalleryApplicationCustomActionParameterResponse({
  /// The default value of the parameter.  Only applies to string types
  final pulumi.Input<String?>? defaultValue,

  /// A description to help users understand what this parameter means
  final pulumi.Input<String?>? description,

  /// The name of the custom action.  Must be unique within the Gallery Application Version.
  required final pulumi.Input<String> name,

  /// Indicates whether this parameter must be passed when running the custom action.
  final pulumi.Input<bool?>? required,

  /// Specifies the type of the custom action parameter. Possible values are: String, ConfigurationDataBlob or LogOutputBlob
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'description': ?description,
      'name': name,
      'required': ?required,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
