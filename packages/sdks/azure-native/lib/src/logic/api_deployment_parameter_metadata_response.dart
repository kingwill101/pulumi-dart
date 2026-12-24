// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The API deployment parameter metadata.
class const ApiDeploymentParameterMetadataResponse({
  /// The description.
  final pulumi.Input<String?>? description,

  /// The display name.
  final pulumi.Input<String?>? displayName,

  /// Indicates whether its required.
  final pulumi.Input<bool?>? isRequired,

  /// The type.
  final pulumi.Input<String?>? type,

  /// The visibility.
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'isRequired': ?isRequired,
      'type': ?type,
      'visibility': ?visibility,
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
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
