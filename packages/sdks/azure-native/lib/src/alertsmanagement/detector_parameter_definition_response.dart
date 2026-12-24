// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detector parameter definition.
class const DetectorParameterDefinitionResponse({
  /// The detector parameter description.
  final pulumi.Input<String?>? description,

  /// The detector parameter display name.
  final pulumi.Input<String?>? displayName,

  /// A value indicating whether this detector parameter is mandatory.
  final pulumi.Input<bool?>? isMandatory,

  /// The detector parameter name.
  final pulumi.Input<String?>? name,

  /// The detector parameter type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'isMandatory': ?isMandatory,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isMandatory: pulumi.decodeOptionalInput(
        map['isMandatory'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
