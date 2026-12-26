import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_args.dart';
import 'project_state.dart';

class Project extends pulumi.CustomResource {
  /// The project creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The project name.
  late final pulumi.Output<String> name;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// The project ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The region where the project is hosted. Defaults to the server's configured region. Changing this forces a new resource to be created.
  late final pulumi.Output<String> region;

  /// The project status.
  late final pulumi.Output<String> status;

  /// The ID of the team that owns the project.
  late final pulumi.Output<String> teamId;

  /// The project last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Project].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Project]. {@macro pulumi_index_project_project_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Project(
    String name, {
    ProjectArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/project:Project',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    projectId = registerOutput<String>('projectId');
    region = registerOutput<String>('region');
    status = registerOutput<String>('status');
    teamId = registerOutput<String>('teamId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Project] resource's state with the given [name] and [id].
  static Project get(
    String name,
    pulumi.Input<String> id, {
    ProjectState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Project._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Project._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/project:Project',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    projectId = registerOutput<String>('projectId');
    region = registerOutput<String>('region');
    status = registerOutput<String>('status');
    teamId = registerOutput<String>('teamId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Project] resource.
  Project.reference(String urn)
    : super(
        'appwrite:index/project:Project',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    projectId = registerOutput<String>('projectId');
    region = registerOutput<String>('region');
    status = registerOutput<String>('status');
    teamId = registerOutput<String>('teamId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
