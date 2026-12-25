import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_index_project_project_args_doc}
class const ProjectArgs({
  /// The project name.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The project ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The region where the project is hosted. Defaults to the server's configured region. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'organizationId': ?organizationId,
      'projectId': ?projectId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
