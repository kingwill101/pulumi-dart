// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProject.
class const GetProjectResult({
  /// The date and time when the project was created, (ISO8601)
  final String? createdAt,

  /// The description of the project
  final String? description,

  /// The environment of the project's resources. The possible values are: `Development`, `Staging`, `Production`.
  final String? environment,
  final String? id,
  final bool? isDefault,
  final String? name,

  /// The ID of the project owner.
  final int? ownerId,

  /// The unique universal identifier of the project owner.
  final String? ownerUuid,

  /// The purpose of the project, (Default: "Web Application")
  final String? purpose,

  /// A set of uniform resource names (URNs) for the resources associated with the project
  final List<String>? resources,

  /// The date and time when the project was last updated, (ISO8601)
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'environment': ?environment,
      'id': ?id,
      'isDefault': ?isDefault,
      'name': ?name,
      'ownerId': ?ownerId,
      'ownerUuid': ?ownerUuid,
      'purpose': ?purpose,
      'resources': ?resources,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeInt),
      ownerUuid: pulumi.decodeOptional(map['ownerUuid'], pulumi.decodeString),
      purpose: pulumi.decodeOptional(map['purpose'], pulumi.decodeString),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
