import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_team_args.dart';
import 'auth_team_state.dart';

class AuthTeam extends pulumi.CustomResource {
  /// The team ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> authTeamId;

  /// The team creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The team name.
  late final pulumi.Output<String> name;

  /// The team's preferences, shared by every member, as a JSON-encoded object. Use jsonencode to write it and jsondecode to read it. When omitted, Terraform leaves the preferences as they are and reports what the server holds. Setting it replaces the whole object. Appwrite does not accept an empty object, so preferences cannot be cleared once set: "{}" is rejected at plan time for a team that has preferences.
  late final pulumi.Output<String> prefs;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Roles for new team members. Defaults to ["owner"].
  late final pulumi.Output<List<String>?> roles;

  /// The team last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [AuthTeam].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AuthTeam]. {@macro pulumi_index_auth_team_auth_team_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AuthTeam(
    String name, {
    AuthTeamArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authTeam:AuthTeam',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    authTeamId = registerOutput<String>('authTeamId');
    createdAt = registerOutput<String>('createdAt');
    this.name = registerOutput<String>('name');
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
    roles = registerOutput<List<String>?>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [AuthTeam] resource's state with the given [name] and [id].
  static AuthTeam get(
    String name,
    pulumi.Input<String> id, {
    AuthTeamState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AuthTeam._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AuthTeam._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authTeam:AuthTeam',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    authTeamId = registerOutput<String>('authTeamId');
    createdAt = registerOutput<String>('createdAt');
    this.name = registerOutput<String>('name');
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
    roles = registerOutput<List<String>?>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [AuthTeam] resource.
  AuthTeam.reference(String urn)
    : super(
        'appwrite:index/authTeam:AuthTeam',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    authTeamId = registerOutput<String>('authTeamId');
    createdAt = registerOutput<String>('createdAt');
    name = registerOutput<String>('name');
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
    roles = registerOutput<List<String>?>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }
}
