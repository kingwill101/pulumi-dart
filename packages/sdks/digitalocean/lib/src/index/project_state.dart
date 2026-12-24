// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// the date and time when the project was created, (ISO8601)
  final pulumi.Input<String?>? createdAt,

  /// the description of the project
  final pulumi.Input<String?>? description,

  /// the environment of the project's resources. The possible values are: `Development`, `Staging`, `Production`)
  final pulumi.Input<String?>? environment,

  /// a boolean indicating whether or not the project is the default project. (Default: "false")
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Project
  final pulumi.Input<String?>? name,

  /// the id of the project owner.
  final pulumi.Input<int?>? ownerId,

  /// the unique universal identifier of the project owner.
  final pulumi.Input<String?>? ownerUuid,

  /// the purpose of the project, (Default: "Web Application")
  final pulumi.Input<String?>? purpose,

  /// a list of uniform resource names (URNs) for the resources associated with the project
  final pulumi.Input<List<String>?>? resources,

  /// the date and time when the project was last updated, (ISO8601)
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'environment': ?environment,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeInt),
      ownerUuid: pulumi.decodeOptionalInput(
        map['ownerUuid'],
        pulumi.decodeString,
      ),
      purpose: pulumi.decodeOptionalInput(map['purpose'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
