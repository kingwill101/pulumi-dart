// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProjectsProject({
  /// The date and time when the project was created, (ISO8601)
  required final pulumi.Input<String> createdAt,

  /// The description of the project
  required final pulumi.Input<String> description,

  /// The environment of the project's resources. The possible values are: `Development`, `Staging`, `Production`.
  required final pulumi.Input<String> environment,

  /// The ID of the project
  required final pulumi.Input<String> id,
  required final pulumi.Input<bool> isDefault,

  /// The name of the project
  required final pulumi.Input<String> name,

  /// The ID of the project owner
  required final pulumi.Input<int> ownerId,

  /// The unique universal identifier of the project owner
  required final pulumi.Input<String> ownerUuid,

  /// The purpose of the project (Default: "Web Application")
  required final pulumi.Input<String> purpose,

  /// A set of uniform resource names (URNs) for the resources associated with the project
  required final pulumi.Input<List<String>> resources,

  /// The date and time when the project was last updated, (ISO8601)
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'environment': environment,
      'id': id,
      'isDefault': isDefault,
      'name': name,
      'ownerId': ownerId,
      'ownerUuid': ownerUuid,
      'purpose': purpose,
      'resources': resources,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeInt),
      ownerUuid: pulumi.decodeInput(map['ownerUuid'], pulumi.decodeString),
      purpose: pulumi.decodeInput(map['purpose'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
