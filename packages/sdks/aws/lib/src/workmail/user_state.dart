// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// City where the user is located.
  final pulumi.Input<String?>? city,

  /// Company associated with the user.
  final pulumi.Input<String?>? company,

  /// Country where the user is located.
  final pulumi.Input<String?>? country,

  /// Department associated with the user.
  final pulumi.Input<String?>? department,

  /// Timestamp when the user was disabled from WorkMail use.
  final pulumi.Input<String?>? disabledDate,

  /// Display name of the user.
  final pulumi.Input<String?>? displayName,

  /// Primary email address used to register the user with WorkMail. Changing this value forces replacement.
  final pulumi.Input<String?>? email,

  /// Timestamp when the user was enabled for WorkMail use.
  final pulumi.Input<String?>? enabledDate,

  /// First name of the user.
  final pulumi.Input<String?>? firstName,

  /// Whether to hide the user from the global address list. Defaults to `false`.
  final pulumi.Input<bool?>? hiddenFromGlobalAddressList,

  /// Identity store ID from IAM Identity Center associated with the user.
  final pulumi.Input<String?>? identityProviderIdentityStoreId,

  /// User ID from IAM Identity Center associated with the user.
  final pulumi.Input<String?>? identityProviderUserId,

  /// Initials of the user.
  final pulumi.Input<String?>? initials,

  /// Job title of the user.
  final pulumi.Input<String?>? jobTitle,

  /// Last name of the user.
  final pulumi.Input<String?>? lastName,

  /// Timestamp when the mailbox was removed for the user.
  final pulumi.Input<String?>? mailboxDeprovisionedDate,

  /// Timestamp when the mailbox was created for the user.
  final pulumi.Input<String?>? mailboxProvisionedDate,

  /// Username of the user.
  final pulumi.Input<String?>? name,

  /// Office where the user is located.
  final pulumi.Input<String?>? office,

  /// Identifier of the WorkMail organization where the user is managed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? organizationId,

  /// Password to set for the user.
  final pulumi.Input<String?>? password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current WorkMail state of the user.
  final pulumi.Input<String?>? state,

  /// Street address of the user.
  final pulumi.Input<String?>? street,

  /// Telephone number of the user.
  final pulumi.Input<String?>? telephone,

  /// Identifier of the user.
  final pulumi.Input<String?>? userId,

  /// Role assigned to the user. Valid values are `USER`, `REMOTE_USER`, `RESOURCE`, and `SYSTEM_USER`.
  final pulumi.Input<String?>? userRole,

  /// ZIP or postal code of the user.
  final pulumi.Input<String?>? zipCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'company': ?company,
      'country': ?country,
      'department': ?department,
      'disabledDate': ?disabledDate,
      'displayName': ?displayName,
      'email': ?email,
      'enabledDate': ?enabledDate,
      'firstName': ?firstName,
      'hiddenFromGlobalAddressList': ?hiddenFromGlobalAddressList,
      'identityProviderIdentityStoreId': ?identityProviderIdentityStoreId,
      'identityProviderUserId': ?identityProviderUserId,
      'initials': ?initials,
      'jobTitle': ?jobTitle,
      'lastName': ?lastName,
      'mailboxDeprovisionedDate': ?mailboxDeprovisionedDate,
      'mailboxProvisionedDate': ?mailboxProvisionedDate,
      'name': ?name,
      'office': ?office,
      'organizationId': ?organizationId,
      'password': ?password,
      'region': ?region,
      'state': ?state,
      'street': ?street,
      'telephone': ?telephone,
      'userId': ?userId,
      'userRole': ?userRole,
      'zipCode': ?zipCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      company: pulumi.decodeOptionalInput(map['company'], pulumi.decodeString),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      department: pulumi.decodeOptionalInput(
        map['department'],
        pulumi.decodeString,
      ),
      disabledDate: pulumi.decodeOptionalInput(
        map['disabledDate'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      enabledDate: pulumi.decodeOptionalInput(
        map['enabledDate'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      hiddenFromGlobalAddressList: pulumi.decodeOptionalInput(
        map['hiddenFromGlobalAddressList'],
        pulumi.decodeBool,
      ),
      identityProviderIdentityStoreId: pulumi.decodeOptionalInput(
        map['identityProviderIdentityStoreId'],
        pulumi.decodeString,
      ),
      identityProviderUserId: pulumi.decodeOptionalInput(
        map['identityProviderUserId'],
        pulumi.decodeString,
      ),
      initials: pulumi.decodeOptionalInput(
        map['initials'],
        pulumi.decodeString,
      ),
      jobTitle: pulumi.decodeOptionalInput(
        map['jobTitle'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      mailboxDeprovisionedDate: pulumi.decodeOptionalInput(
        map['mailboxDeprovisionedDate'],
        pulumi.decodeString,
      ),
      mailboxProvisionedDate: pulumi.decodeOptionalInput(
        map['mailboxProvisionedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      office: pulumi.decodeOptionalInput(map['office'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      street: pulumi.decodeOptionalInput(map['street'], pulumi.decodeString),
      telephone: pulumi.decodeOptionalInput(
        map['telephone'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      userRole: pulumi.decodeOptionalInput(
        map['userRole'],
        pulumi.decodeString,
      ),
      zipCode: pulumi.decodeOptionalInput(map['zipCode'], pulumi.decodeString),
    );
  }
}
