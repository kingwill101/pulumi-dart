import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OrganizationMembership resources.
class const OrganizationMembershipState({
  /// Whether the member has joined the organization. Always true for a membership created by this resource; an imported membership may still be a pending invitation, which the member accepts from the email Appwrite sent them.
  final pulumi.Input<bool?>? confirm,

  /// The membership creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The email address of the member. Appwrite adds the account with this address, or creates one if there is none. Appwrite matches it in lowercase. Not read back: a later change to the account's address shows in user_email, not here. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? email,

  /// When the member joined the organization, in ISO 8601 format. Empty for a pending invitation.
  final pulumi.Input<String?>? joinedAt,

  /// The name to give the account Appwrite creates when email matches none. Ignored when the account already exists. Defaults to the email address. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The member's roles in the organization, such as owner, developer, editor, analyst or billing. Granting owner needs an organization API key an owner created. Order does not matter. Updated in place.
  final pulumi.Input<List<String>?>? roles,

  /// The membership last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The member's current email address.
  final pulumi.Input<String?>? userEmail,

  /// The ID of an existing Appwrite account to add to the organization. When the member is given by email instead, this is the ID of the account Appwrite matched or created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userId,

  /// The member's current name.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confirm': ?confirm,
      'createdAt': ?createdAt,
      'email': ?email,
      'joinedAt': ?joinedAt,
      'name': ?name,
      'organizationId': ?organizationId,
      'roles': ?roles,
      'updatedAt': ?updatedAt,
      'userEmail': ?userEmail,
      'userId': ?userId,
      'userName': ?userName,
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
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
    );
  }
}
