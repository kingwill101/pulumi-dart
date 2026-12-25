import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_auth_team_membership_auth_team_membership_args_doc}
/// The set of arguments for AuthTeamMembership.
/// {@endtemplate}
/// {@macro pulumi_index_auth_team_membership_auth_team_membership_args_doc}
class const AuthTeamMembershipArgs({
  /// The email address of the member. Appwrite adds the user with this address, or creates one if there is none. Appwrite matches it in lowercase. Not read back: a later change to the user's address shows in user_email, not here. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? email,

  /// The name to give the user Appwrite creates when email or phone matches no user. Ignored when the user already exists. Defaults to the email address, or no name for a phone number. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The phone number of the member, in E.164 format such as +16175551212. Appwrite adds the user with this number, or creates one if there is none. Not read back: a later change to the user's number shows in user_phone, not here. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? phone,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The member's roles in the team, which permissions refer to as team:TEAM_ID/ROLE. May be empty. Order does not matter. Updated in place.
  required final pulumi.Input<List<String>> roles,

  /// The ID of the team. Changing this forces a new resource to be created.
  required final pulumi.Input<String> teamId,

  /// The ID of an existing user to add to the team. When the member is given by email or phone instead, this is the ID of the user Appwrite matched or created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'name': ?name,
      'phone': ?phone,
      'projectId': ?projectId,
      'roles': roles,
      'teamId': teamId,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeInput(map['teamId'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
