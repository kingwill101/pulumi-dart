import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_environment_args.dart';
import 'project_environment_state.dart';

class ProjectEnvironment extends pulumi.CustomResource {
  /// The environment creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The environment name.
  late final pulumi.Output<String> name;

  /// The environment ID, unique within the project, such as `staging`. Requests act in the environment when they send the project's ID in the `X-Appwrite-Project` header and this one in `X-Appwrite-Environment`. Lowercase letters, digits and hyphens, not starting with a hyphen, at most 36 characters. Generated when left out. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectEnvironmentId;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The types of resource to copy from the project when the environment is created: `user`, `team`, `membership`, `auth-methods`, `policies`, `oauth2-provider`, `database`, `documentsdb`, `vectorsdb`, `table`, `collection`, `column`, `attribute`, `index`, `row`, `document`, `bucket`, `file`, `function`, `environment-variable`, `deployment`, `site`, `site-variable`, `site-deployment`, `provider`, `topic`, `subscriber`, `platform`, `smtp`, `project-variable`, `project-protocols`, `project-labels`, `project-services`, `project-email-template`. A structural type such as `database` or `bucket` copies the structure and its settings; `row`, `file`, `user`, `membership`, `deployment` and `site-deployment` copy what it holds. `user` copies the 90 newest users only, so an environment, which can hold 100, keeps room for test accounts; the memberships of users left behind are not copied. The copy runs in the background after the environment is created, so the apply finishes before it does. Left out, the environment starts empty. The copy is only made at creation, so changing this on an environment Terraform created forces a new resource to be created, which deletes the environment and copies the project again. On an imported environment, setting it is recorded without copying anything.
  late final pulumi.Output<List<String>?> resources;

  /// The environment last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [ProjectEnvironment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectEnvironment]. {@macro pulumi_index_project_environment_project_environment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectEnvironment(
    String name, {
    ProjectEnvironmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectEnvironment:ProjectEnvironment',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    this.name = registerOutput<String>('name');
    projectEnvironmentId = registerOutput<String>('projectEnvironmentId');
    projectId = registerOutput<String>('projectId');
    resources = registerOutput<List<String>?>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [ProjectEnvironment] resource's state with the given [name] and [id].
  static ProjectEnvironment get(
    String name,
    pulumi.Input<String> id, {
    ProjectEnvironmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectEnvironment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectEnvironment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectEnvironment:ProjectEnvironment',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    this.name = registerOutput<String>('name');
    projectEnvironmentId = registerOutput<String>('projectEnvironmentId');
    projectId = registerOutput<String>('projectId');
    resources = registerOutput<List<String>?>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [ProjectEnvironment] resource.
  ProjectEnvironment.reference(String urn)
    : super(
        'appwrite:index/projectEnvironment:ProjectEnvironment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    name = registerOutput<String>('name');
    projectEnvironmentId = registerOutput<String>('projectEnvironmentId');
    projectId = registerOutput<String>('projectId');
    resources = registerOutput<List<String>?>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }
}
