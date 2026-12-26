import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_services_args.dart';
import 'project_services_state.dart';

class ProjectServices extends pulumi.CustomResource {
  /// Whether the Account service is enabled. Users call it to sign up, sign in and manage their own account. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> account;

  /// Whether the Advisor service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> advisor;

  /// Whether the Avatars service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> avatars;

  /// Whether the legacy Databases service (collections and documents) is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> databases;

  /// Whether the Functions service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> functions;

  /// Whether the GraphQL service is enabled. This does not switch the GraphQL endpoint itself; `graphql` on appwrite.ProjectProtocols does. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> graphql;

  /// Whether the Health service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> health;

  /// Whether the Locale service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> locale;

  /// Whether the Messaging service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> messaging;

  /// Whether the Migrations service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> migrations;

  /// Whether the Project service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> project;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether the Proxy service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> proxy;

  /// Whether the Sites service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> sites;

  /// Whether the Storage service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> storage;

  /// Whether the TablesDB service (tables and rows) is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> tablesdb;

  /// Whether the Teams service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> teams;

  /// Whether the Users service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> users;

  /// Whether the VCS service is enabled. It connects Git repositories to functions and sites. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> vcs;

  /// Creates a new [ProjectServices].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectServices]. {@macro pulumi_index_project_services_project_services_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectServices(
    String name, {
    ProjectServicesArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectServices:ProjectServices',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    account = registerOutput<bool?>('account');
    advisor = registerOutput<bool?>('advisor');
    avatars = registerOutput<bool?>('avatars');
    databases = registerOutput<bool?>('databases');
    functions = registerOutput<bool?>('functions');
    graphql = registerOutput<bool?>('graphql');
    health = registerOutput<bool?>('health');
    locale = registerOutput<bool?>('locale');
    messaging = registerOutput<bool?>('messaging');
    migrations = registerOutput<bool?>('migrations');
    project = registerOutput<bool?>('project');
    projectId = registerOutput<String>('projectId');
    proxy = registerOutput<bool?>('proxy');
    sites = registerOutput<bool?>('sites');
    storage = registerOutput<bool?>('storage');
    tablesdb = registerOutput<bool?>('tablesdb');
    teams = registerOutput<bool?>('teams');
    users = registerOutput<bool?>('users');
    vcs = registerOutput<bool?>('vcs');
  }

  /// Gets an existing [ProjectServices] resource's state with the given [name] and [id].
  static ProjectServices get(
    String name,
    pulumi.Input<String> id, {
    ProjectServicesState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectServices._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectServices._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectServices:ProjectServices',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    account = registerOutput<bool?>('account');
    advisor = registerOutput<bool?>('advisor');
    avatars = registerOutput<bool?>('avatars');
    databases = registerOutput<bool?>('databases');
    functions = registerOutput<bool?>('functions');
    graphql = registerOutput<bool?>('graphql');
    health = registerOutput<bool?>('health');
    locale = registerOutput<bool?>('locale');
    messaging = registerOutput<bool?>('messaging');
    migrations = registerOutput<bool?>('migrations');
    project = registerOutput<bool?>('project');
    projectId = registerOutput<String>('projectId');
    proxy = registerOutput<bool?>('proxy');
    sites = registerOutput<bool?>('sites');
    storage = registerOutput<bool?>('storage');
    tablesdb = registerOutput<bool?>('tablesdb');
    teams = registerOutput<bool?>('teams');
    users = registerOutput<bool?>('users');
    vcs = registerOutput<bool?>('vcs');
  }

  /// Creates a typed reference to an existing [ProjectServices] resource.
  ProjectServices.reference(String urn)
    : super(
        'appwrite:index/projectServices:ProjectServices',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    account = registerOutput<bool?>('account');
    advisor = registerOutput<bool?>('advisor');
    avatars = registerOutput<bool?>('avatars');
    databases = registerOutput<bool?>('databases');
    functions = registerOutput<bool?>('functions');
    graphql = registerOutput<bool?>('graphql');
    health = registerOutput<bool?>('health');
    locale = registerOutput<bool?>('locale');
    messaging = registerOutput<bool?>('messaging');
    migrations = registerOutput<bool?>('migrations');
    project = registerOutput<bool?>('project');
    projectId = registerOutput<String>('projectId');
    proxy = registerOutput<bool?>('proxy');
    sites = registerOutput<bool?>('sites');
    storage = registerOutput<bool?>('storage');
    tablesdb = registerOutput<bool?>('tablesdb');
    teams = registerOutput<bool?>('teams');
    users = registerOutput<bool?>('users');
    vcs = registerOutput<bool?>('vcs');
  }
}
