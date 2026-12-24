// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container for data asset versions.
class DataContainerPropertiesResponse {
  /// [Required] Specifies the type of data.
  final pulumi.Input<String> dataType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// The latest version inside this container.
  final pulumi.Input<String> latestVersion;

  /// The next auto incremental version
  final pulumi.Input<String> nextVersion;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [DataContainerPropertiesResponse].
  /// [dataType] [Required] Specifies the type of data.
  /// [description] The asset description text.
  /// [isArchived] Is the asset archived?
  /// [latestVersion] The latest version inside this container.
  /// [nextVersion] The next auto incremental version
  /// [properties] The asset property dictionary.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    required this.dataType,
    this.description,
    pulumi.Input<bool?>? isArchived,
    required this.latestVersion,
    required this.nextVersion,
    this.properties,
    this.tags,
  }) : isArchived = isArchived ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'description': ?description,
      'isArchived': ?isArchived,
      'latestVersion': latestVersion,
      'nextVersion': nextVersion,
      'properties': ?properties,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
      ),
      latestVersion: pulumi.decodeInput(
        map['latestVersion'],
        pulumi.decodeString,
      ),
      nextVersion: pulumi.decodeInput(map['nextVersion'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
