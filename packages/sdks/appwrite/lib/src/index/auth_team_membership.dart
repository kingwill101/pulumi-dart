import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_team_membership_args.dart';
import 'auth_team_membership_state.dart';

class AuthTeamMembership extends pulumi.CustomResource {
  /// Whether the user has joined the team. Always true for a membership created by this resource; an imported membership may still be a pending invitation.
  late final pulumi.Output<bool> confirm;

  /// The membership creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The email address of the member. Appwrite adds the user with this address, or creates one if there is none. Appwrite matches it in lowercase. Not read back: a later change to the user's address shows in user_email, not here. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> email;

  /// When the user joined the team, in ISO 8601 format. Empty for a pending invitation.
  late final pulumi.Output<String> joinedAt;

  /// The name to give the user Appwrite creates when email or phone matches no user. Ignored when the user already exists. Defaults to the email address, or no name for a phone number. Changing this forces a new resource to be created.
  late final pulumi.Output<String> name;

  /// The phone number of the member, in E.164 format such as +16175551212. Appwrite adds the user with this number, or creates one if there is none. Not read back: a later change to the user's number shows in user_phone, not here. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> phone;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The member's roles in the team, which permissions refer to as team:TEAM_ID/ROLE. May be empty. Order does not matter. Updated in place.
  late final pulumi.Output<List<String>> roles;

  /// The ID of the team. Changing this forces a new resource to be created.
  late final pulumi.Output<String> teamId;

  /// The membership last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The member's current email address.
  late final pulumi.Output<String> userEmail;

  /// The ID of an existing user to add to the team. When the member is given by email or phone instead, this is the ID of the user Appwrite matched or created. Changing this forces a new resource to be created.
  late final pulumi.Output<String> userId;

  /// The member's current name.
  late final pulumi.Output<String> userName;

  /// The member's current phone number.
  late final pulumi.Output<String> userPhone;

  /// Creates a new [AuthTeamMembership].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AuthTeamMembership]. {@macro pulumi_index_auth_team_membership_auth_team_membership_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AuthTeamMembership(
    String name, {
    AuthTeamMembershipArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authTeamMembership:AuthTeamMembership',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    confirm = registerOutput<bool>('confirm');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    joinedAt = registerOutput<String>('joinedAt');
    this.name = registerOutput<String>('name');
    phone = registerOutput<String?>('phone');
    projectId = registerOutput<String>('projectId');
    roles = registerOutput<List<String>>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    teamId = registerOutput<String>('teamId');
    updatedAt = registerOutput<String>('updatedAt');
    userEmail = registerOutput<String>('userEmail');
    userId = registerOutput<String>('userId');
    userName = registerOutput<String>('userName');
    userPhone = registerOutput<String>('userPhone');
  }

  /// Gets an existing [AuthTeamMembership] resource's state with the given [name] and [id].
  static AuthTeamMembership get(
    String name,
    pulumi.Input<String> id, {
    AuthTeamMembershipState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AuthTeamMembership._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AuthTeamMembership._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authTeamMembership:AuthTeamMembership',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    confirm = registerOutput<bool>('confirm');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    joinedAt = registerOutput<String>('joinedAt');
    this.name = registerOutput<String>('name');
    phone = registerOutput<String?>('phone');
    projectId = registerOutput<String>('projectId');
    roles = registerOutput<List<String>>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    teamId = registerOutput<String>('teamId');
    updatedAt = registerOutput<String>('updatedAt');
    userEmail = registerOutput<String>('userEmail');
    userId = registerOutput<String>('userId');
    userName = registerOutput<String>('userName');
    userPhone = registerOutput<String>('userPhone');
  }

  /// Creates a typed reference to an existing [AuthTeamMembership] resource.
  AuthTeamMembership.reference(String urn)
    : super(
        'appwrite:index/authTeamMembership:AuthTeamMembership',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    confirm = registerOutput<bool>('confirm');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    joinedAt = registerOutput<String>('joinedAt');
    name = registerOutput<String>('name');
    phone = registerOutput<String?>('phone');
    projectId = registerOutput<String>('projectId');
    roles = registerOutput<List<String>>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    teamId = registerOutput<String>('teamId');
    updatedAt = registerOutput<String>('updatedAt');
    userEmail = registerOutput<String>('userEmail');
    userId = registerOutput<String>('userId');
    userName = registerOutput<String>('userName');
    userPhone = registerOutput<String>('userPhone');
  }
}
