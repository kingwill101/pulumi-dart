// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Code asset version details.
class CodeVersionPropertiesResponse {
  /// Uri where code is located
  final pulumi.Input<String?>? codeUri;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// If the name version are system generated (anonymous registration).
  final pulumi.Input<bool?>? isAnonymous;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Provisioning state for the code version.
  final pulumi.Input<String> provisioningState;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [CodeVersionPropertiesResponse].
  /// [codeUri] Uri where code is located
  /// [description] The asset description text.
  /// [isAnonymous] If the name version are system generated (anonymous registration).
  /// [isArchived] Is the asset archived?
  /// [properties] The asset property dictionary.
  /// [provisioningState] Provisioning state for the code version.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.codeUri,
    this.description,
    pulumi.Input<bool?>? isAnonymous,
    pulumi.Input<bool?>? isArchived,
    this.properties,
    required this.provisioningState,
    this.tags,
  }) : isAnonymous = isAnonymous ?? pulumi.Input.fromValue(false),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeUri': ?codeUri,
      'description': ?description,
      'isAnonymous': ?isAnonymous,
      'isArchived': ?isArchived,
      'properties': ?properties,
      'provisioningState': provisioningState,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeUri: pulumi.decodeOptionalInput(map['codeUri'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isAnonymous: pulumi.decodeOptionalInput(
        map['isAnonymous'],
        pulumi.decodeBool,
      ),
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
