import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_services_project_services_args_doc}
/// The set of arguments for ProjectServices.
/// {@endtemplate}
/// {@macro pulumi_index_project_services_project_services_args_doc}
class const ProjectServicesArgs({
  /// Whether the Account service is enabled. Users call it to sign up, sign in and manage their own account. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? account,

  /// Whether the Advisor service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? advisor,

  /// Whether the Avatars service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? avatars,

  /// Whether the legacy Databases service (collections and documents) is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? databases,

  /// Whether the Functions service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? functions,

  /// Whether the GraphQL service is enabled. This does not switch the GraphQL endpoint itself; `graphql` on appwrite.ProjectProtocols does. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? graphql,

  /// Whether the Health service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? health,

  /// Whether the Locale service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? locale,

  /// Whether the Messaging service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? messaging,

  /// Whether the Migrations service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? migrations,

  /// Whether the Project service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? project,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether the Proxy service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? proxy,

  /// Whether the Sites service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? sites,

  /// Whether the Storage service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? storage,

  /// Whether the TablesDB service (tables and rows) is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? tablesdb,

  /// Whether the Teams service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? teams,

  /// Whether the Users service is enabled. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? users,

  /// Whether the VCS service is enabled. It connects Git repositories to functions and sites. Left unset, the service is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? vcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account,
      'advisor': ?advisor,
      'avatars': ?avatars,
      'databases': ?databases,
      'functions': ?functions,
      'graphql': ?graphql,
      'health': ?health,
      'locale': ?locale,
      'messaging': ?messaging,
      'migrations': ?migrations,
      'project': ?project,
      'projectId': ?projectId,
      'proxy': ?proxy,
      'sites': ?sites,
      'storage': ?storage,
      'tablesdb': ?tablesdb,
      'teams': ?teams,
      'users': ?users,
      'vcs': ?vcs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalInput(map['account'], pulumi.decodeBool),
      advisor: pulumi.decodeOptionalInput(map['advisor'], pulumi.decodeBool),
      avatars: pulumi.decodeOptionalInput(map['avatars'], pulumi.decodeBool),
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        pulumi.decodeBool,
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        pulumi.decodeBool,
      ),
      graphql: pulumi.decodeOptionalInput(map['graphql'], pulumi.decodeBool),
      health: pulumi.decodeOptionalInput(map['health'], pulumi.decodeBool),
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeBool),
      messaging: pulumi.decodeOptionalInput(
        map['messaging'],
        pulumi.decodeBool,
      ),
      migrations: pulumi.decodeOptionalInput(
        map['migrations'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeBool),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      proxy: pulumi.decodeOptionalInput(map['proxy'], pulumi.decodeBool),
      sites: pulumi.decodeOptionalInput(map['sites'], pulumi.decodeBool),
      storage: pulumi.decodeOptionalInput(map['storage'], pulumi.decodeBool),
      tablesdb: pulumi.decodeOptionalInput(map['tablesdb'], pulumi.decodeBool),
      teams: pulumi.decodeOptionalInput(map['teams'], pulumi.decodeBool),
      users: pulumi.decodeOptionalInput(map['users'], pulumi.decodeBool),
      vcs: pulumi.decodeOptionalInput(map['vcs'], pulumi.decodeBool),
    );
  }
}
