import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthTeamMembership resources.
class const AuthTeamMembershipState({
  /// Whether the user has joined the team. Always true for a membership created by this resource; an imported membership may still be a pending invitation.
  final pulumi.Input<bool?>? confirm,

  /// The membership creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The email address of the member. Appwrite adds the user with this address, or creates one if there is none. Appwrite matches it in lowercase. Not read back: a later change to the user's address shows in user_email, not here. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? email,

  /// When the user joined the team, in ISO 8601 format. Empty for a pending invitation.
  final pulumi.Input<String?>? joinedAt,

  /// The name to give the user Appwrite creates when email or phone matches no user. Ignored when the user already exists. Defaults to the email address, or no name for a phone number. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The phone number of the member, in E.164 format such as +16175551212. Appwrite adds the user with this number, or creates one if there is none. Not read back: a later change to the user's number shows in user_phone, not here. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? phone,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The member's roles in the team, which permissions refer to as team:TEAM_ID/ROLE. May be empty. Order does not matter. Updated in place.
  final pulumi.Input<List<String>?>? roles,

  /// The ID of the team. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? teamId,

  /// The membership last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The member's current email address.
  final pulumi.Input<String?>? userEmail,

  /// The ID of an existing user to add to the team. When the member is given by email or phone instead, this is the ID of the user Appwrite matched or created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userId,

  /// The member's current name.
  final pulumi.Input<String?>? userName,

  /// The member's current phone number.
  final pulumi.Input<String?>? userPhone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confirm': ?confirm,
      'createdAt': ?createdAt,
      'email': ?email,
      'joinedAt': ?joinedAt,
      'name': ?name,
      'phone': ?phone,
      'projectId': ?projectId,
      'roles': ?roles,
      'teamId': ?teamId,
      'updatedAt': ?updatedAt,
      'userEmail': ?userEmail,
      'userId': ?userId,
      'userName': ?userName,
      'userPhone': ?userPhone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confirm: pulumi.decodeOptionalInput(map['confirm'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      joinedAt: pulumi.decodeOptionalInput(
        map['joinedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      userEmail: pulumi.decodeOptionalInput(
        map['userEmail'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      userPhone: pulumi.decodeOptionalInput(
        map['userPhone'],
        pulumi.decodeString,
      ),
    );
  }
}
