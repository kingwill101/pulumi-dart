import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_organization_membership_organization_membership_args_doc}
/// The set of arguments for OrganizationMembership.
/// {@endtemplate}
/// {@macro pulumi_index_organization_membership_organization_membership_args_doc}
class const OrganizationMembershipArgs({
  /// The email address of the member. Appwrite adds the account with this address, or creates one if there is none. Appwrite matches it in lowercase. Not read back: a later change to the account's address shows in user_email, not here. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? email,

  /// The name to give the account Appwrite creates when email matches none. Ignored when the account already exists. Defaults to the email address. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The member's roles in the organization, such as owner, developer, editor, analyst or billing. Granting owner needs an organization API key an owner created. Order does not matter. Updated in place.
  required final pulumi.Input<List<String>> roles,

  /// The ID of an existing Appwrite account to add to the organization. When the member is given by email instead, this is the ID of the account Appwrite matched or created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'name': ?name,
      'organizationId': ?organizationId,
      'roles': roles,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
