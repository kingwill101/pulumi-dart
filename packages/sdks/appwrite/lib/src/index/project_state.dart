import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// The project creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The project name.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The project ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The region where the project is hosted. Defaults to the server's configured region. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? region,

  /// The project status.
  final pulumi.Input<String?>? status,

  /// The ID of the team that owns the project.
  final pulumi.Input<String?>? teamId,

  /// The project last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'name': ?name,
      'organizationId': ?organizationId,
      'projectId': ?projectId,
      'region': ?region,
      'status': ?status,
      'teamId': ?teamId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
