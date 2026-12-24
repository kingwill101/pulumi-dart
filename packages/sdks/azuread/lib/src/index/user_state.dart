// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// A freeform field for the user to describe themselves
  final pulumi.Input<String?>? aboutMe,

  /// Whether or not the account should be enabled.
  final pulumi.Input<bool?>? accountEnabled,

  /// The age group of the user. Supported values are `Adult`, `NotAdult` and `Minor`. Omit this property or specify a blank string to unset.
  final pulumi.Input<String?>? ageGroup,

  /// A list of telephone numbers for the user. Only one number can be set for this property. Read-only for users synced with Azure AD Connect.
  final pulumi.Input<List<String>?>? businessPhones,

  /// The city in which the user is located.
  final pulumi.Input<String?>? city,

  /// The company name which the user is associated. This property can be useful for describing the company that an external user comes from.
  final pulumi.Input<String?>? companyName,

  /// Whether consent has been obtained for minors. Supported values are `Granted`, `Denied` and `NotRequired`. Omit this property or specify a blank string to unset.
  final pulumi.Input<String?>? consentProvidedForMinor,

  /// The cost center associated with the user.
  final pulumi.Input<String?>? costCenter,

  /// The country/region in which the user is located. Examples include: `NO`, `JP`, and `GB`.
  final pulumi.Input<String?>? country,

  /// Indicates whether the user account was created as a regular school or work account (`null`), an external account (`Invitation`), a local account for an Azure Active Directory B2C tenant (`LocalAccount`) or self-service sign-up using email verification (`EmailVerified`).
  final pulumi.Input<String?>? creationType,

  /// The name for the department in which the user works.
  final pulumi.Input<String?>? department,

  /// Whether the user's password is exempt from expiring. Defaults to `false`.
  final pulumi.Input<bool?>? disablePasswordExpiration,

  /// Whether the user is allowed weaker passwords than the default policy to be specified. Defaults to `false`.
  final pulumi.Input<bool?>? disableStrongPassword,

  /// The name to display in the address book for the user.
  final pulumi.Input<String?>? displayName,

  /// The name of the division in which the user works.
  final pulumi.Input<String?>? division,

  /// The hire date of the user, formatted as an RFC3339 date string (e.g. `2018-01-01T01:02:03Z`).
  final pulumi.Input<String?>? employeeHireDate,

  /// The employee identifier assigned to the user by the organisation.
  final pulumi.Input<String?>? employeeId,

  /// Captures enterprise worker type. For example, Employee, Contractor, Consultant, or Vendor.
  final pulumi.Input<String?>? employeeType,

  /// For an external user invited to the tenant, this property represents the invited user's invitation status. Possible values are `PendingAcceptance` or `Accepted`.
  final pulumi.Input<String?>? externalUserState,

  /// The fax number of the user.
  final pulumi.Input<String?>? faxNumber,

  /// Whether the user is forced to change the password during the next sign-in. Only takes effect when also changing the password. Defaults to `false`.
  final pulumi.Input<bool?>? forcePasswordChange,

  /// The given name (first name) of the user.
  final pulumi.Input<String?>? givenName,

  /// A list of instant message voice over IP (VOIP) session initiation protocol (SIP) addresses for the user.
  final pulumi.Input<List<String>?>? imAddresses,

  /// The user’s job title.
  final pulumi.Input<String?>? jobTitle,

  /// The SMTP address for the user. This property cannot be unset once specified.
  final pulumi.Input<String?>? mail,

  /// The mail alias for the user. Defaults to the user name part of the user principal name (UPN).
  final pulumi.Input<String?>? mailNickname,

  /// The object ID of the user's manager.
  final pulumi.Input<String?>? managerId,

  /// The primary cellular telephone number for the user.
  final pulumi.Input<String?>? mobilePhone,

  /// The object ID of the user.
  final pulumi.Input<String?>? objectId,

  /// The office location in the user's place of business.
  final pulumi.Input<String?>? officeLocation,

  /// The on-premises distinguished name (DN) of the user, synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesDistinguishedName,

  /// The on-premises FQDN, also called dnsDomainName, synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesDomainName,

  /// The value used to associate an on-premise Active Directory user account with their Azure AD user object. This must be specified if you are using a federated domain for the user's `userPrincipalName` property when creating a new user account.
  final pulumi.Input<String?>? onpremisesImmutableId,

  /// The on-premise SAM account name of the user.
  final pulumi.Input<String?>? onpremisesSamAccountName,

  /// The on-premises security identifier (SID), synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesSecurityIdentifier,

  /// Whether this user is synchronised from an on-premises directory (`true`), no longer synchronised (`false`), or has never been synchronised (`null`).
  final pulumi.Input<bool?>? onpremisesSyncEnabled,

  /// The on-premise user principal name of the user.
  final pulumi.Input<String?>? onpremisesUserPrincipalName,

  /// A list of additional email addresses for the user.
  final pulumi.Input<List<String>?>? otherMails,

  /// The password for the user. The password must satisfy minimum requirements as specified by the password policy. The maximum length is 256 characters. This property is required when creating a new user.
  ///
  /// &gt; **Passwords and importing users** Passwords can be changed but not cleared. Removing the `password` property for an existing user resource, or setting the password value to a blank string, will not remove the password. When importing a user, Terraform will not reset the password unless the value is subsequently changed in your configuration.
  final pulumi.Input<String?>? password,

  /// The postal code for the user's postal address. The postal code is specific to the user's country/region. In the United States of America, this attribute contains the ZIP code.
  final pulumi.Input<String?>? postalCode,

  /// The user's preferred language, in ISO 639-1 notation.
  final pulumi.Input<String?>? preferredLanguage,

  /// List of email addresses for the user that direct to the same mailbox.
  final pulumi.Input<List<String>?>? proxyAddresses,

  /// Whether or not the Outlook global address list should include this user. Defaults to `true`.
  final pulumi.Input<bool?>? showInAddressList,

  /// The state or province in the user's address.
  final pulumi.Input<String?>? state,

  /// The street address of the user's place of business.
  final pulumi.Input<String?>? streetAddress,

  /// The user's surname (family name or last name).
  final pulumi.Input<String?>? surname,

  /// The usage location of the user. Required for users that will be assigned licenses due to legal requirement to check for availability of services in countries. The usage location is a two letter country code (ISO standard 3166). Examples include: `NO`, `JP`, and `GB`. Cannot be reset to null once set.
  final pulumi.Input<String?>? usageLocation,

  /// The user principal name (UPN) of the user.
  final pulumi.Input<String?>? userPrincipalName,

  /// The user type in the directory. Possible values are `Guest` or `Member`.
  final pulumi.Input<String?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aboutMe': ?aboutMe,
      'accountEnabled': ?accountEnabled,
      'ageGroup': ?ageGroup,
      'businessPhones': ?businessPhones,
      'city': ?city,
      'companyName': ?companyName,
      'consentProvidedForMinor': ?consentProvidedForMinor,
      'costCenter': ?costCenter,
      'country': ?country,
      'creationType': ?creationType,
      'department': ?department,
      'disablePasswordExpiration': ?disablePasswordExpiration,
      'disableStrongPassword': ?disableStrongPassword,
      'displayName': ?displayName,
      'division': ?division,
      'employeeHireDate': ?employeeHireDate,
      'employeeId': ?employeeId,
      'employeeType': ?employeeType,
      'externalUserState': ?externalUserState,
      'faxNumber': ?faxNumber,
      'forcePasswordChange': ?forcePasswordChange,
      'givenName': ?givenName,
      'imAddresses': ?imAddresses,
      'jobTitle': ?jobTitle,
      'mail': ?mail,
      'mailNickname': ?mailNickname,
      'managerId': ?managerId,
      'mobilePhone': ?mobilePhone,
      'objectId': ?objectId,
      'officeLocation': ?officeLocation,
      'onpremisesDistinguishedName': ?onpremisesDistinguishedName,
      'onpremisesDomainName': ?onpremisesDomainName,
      'onpremisesImmutableId': ?onpremisesImmutableId,
      'onpremisesSamAccountName': ?onpremisesSamAccountName,
      'onpremisesSecurityIdentifier': ?onpremisesSecurityIdentifier,
      'onpremisesSyncEnabled': ?onpremisesSyncEnabled,
      'onpremisesUserPrincipalName': ?onpremisesUserPrincipalName,
      'otherMails': ?otherMails,
      'password': ?password,
      'postalCode': ?postalCode,
      'preferredLanguage': ?preferredLanguage,
      'proxyAddresses': ?proxyAddresses,
      'showInAddressList': ?showInAddressList,
      'state': ?state,
      'streetAddress': ?streetAddress,
      'surname': ?surname,
      'usageLocation': ?usageLocation,
      'userPrincipalName': ?userPrincipalName,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aboutMe: pulumi.decodeOptionalInput(map['aboutMe'], pulumi.decodeString),
      accountEnabled: pulumi.decodeOptionalInput(
        map['accountEnabled'],
        pulumi.decodeBool,
      ),
      ageGroup: pulumi.decodeOptionalInput(
        map['ageGroup'],
        pulumi.decodeString,
      ),
      businessPhones: pulumi.decodeOptionalInput(
        map['businessPhones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      companyName: pulumi.decodeOptionalInput(
        map['companyName'],
        pulumi.decodeString,
      ),
      consentProvidedForMinor: pulumi.decodeOptionalInput(
        map['consentProvidedForMinor'],
        pulumi.decodeString,
      ),
      costCenter: pulumi.decodeOptionalInput(
        map['costCenter'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      creationType: pulumi.decodeOptionalInput(
        map['creationType'],
        pulumi.decodeString,
      ),
      department: pulumi.decodeOptionalInput(
        map['department'],
        pulumi.decodeString,
      ),
      disablePasswordExpiration: pulumi.decodeOptionalInput(
        map['disablePasswordExpiration'],
        pulumi.decodeBool,
      ),
      disableStrongPassword: pulumi.decodeOptionalInput(
        map['disableStrongPassword'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      division: pulumi.decodeOptionalInput(
        map['division'],
        pulumi.decodeString,
      ),
      employeeHireDate: pulumi.decodeOptionalInput(
        map['employeeHireDate'],
        pulumi.decodeString,
      ),
      employeeId: pulumi.decodeOptionalInput(
        map['employeeId'],
        pulumi.decodeString,
      ),
      employeeType: pulumi.decodeOptionalInput(
        map['employeeType'],
        pulumi.decodeString,
      ),
      externalUserState: pulumi.decodeOptionalInput(
        map['externalUserState'],
        pulumi.decodeString,
      ),
      faxNumber: pulumi.decodeOptionalInput(
        map['faxNumber'],
        pulumi.decodeString,
      ),
      forcePasswordChange: pulumi.decodeOptionalInput(
        map['forcePasswordChange'],
        pulumi.decodeBool,
      ),
      givenName: pulumi.decodeOptionalInput(
        map['givenName'],
        pulumi.decodeString,
      ),
      imAddresses: pulumi.decodeOptionalInput(
        map['imAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jobTitle: pulumi.decodeOptionalInput(
        map['jobTitle'],
        pulumi.decodeString,
      ),
      mail: pulumi.decodeOptionalInput(map['mail'], pulumi.decodeString),
      mailNickname: pulumi.decodeOptionalInput(
        map['mailNickname'],
        pulumi.decodeString,
      ),
      managerId: pulumi.decodeOptionalInput(
        map['managerId'],
        pulumi.decodeString,
      ),
      mobilePhone: pulumi.decodeOptionalInput(
        map['mobilePhone'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      officeLocation: pulumi.decodeOptionalInput(
        map['officeLocation'],
        pulumi.decodeString,
      ),
      onpremisesDistinguishedName: pulumi.decodeOptionalInput(
        map['onpremisesDistinguishedName'],
        pulumi.decodeString,
      ),
      onpremisesDomainName: pulumi.decodeOptionalInput(
        map['onpremisesDomainName'],
        pulumi.decodeString,
      ),
      onpremisesImmutableId: pulumi.decodeOptionalInput(
        map['onpremisesImmutableId'],
        pulumi.decodeString,
      ),
      onpremisesSamAccountName: pulumi.decodeOptionalInput(
        map['onpremisesSamAccountName'],
        pulumi.decodeString,
      ),
      onpremisesSecurityIdentifier: pulumi.decodeOptionalInput(
        map['onpremisesSecurityIdentifier'],
        pulumi.decodeString,
      ),
      onpremisesSyncEnabled: pulumi.decodeOptionalInput(
        map['onpremisesSyncEnabled'],
        pulumi.decodeBool,
      ),
      onpremisesUserPrincipalName: pulumi.decodeOptionalInput(
        map['onpremisesUserPrincipalName'],
        pulumi.decodeString,
      ),
      otherMails: pulumi.decodeOptionalInput(
        map['otherMails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      preferredLanguage: pulumi.decodeOptionalInput(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      proxyAddresses: pulumi.decodeOptionalInput(
        map['proxyAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      showInAddressList: pulumi.decodeOptionalInput(
        map['showInAddressList'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      streetAddress: pulumi.decodeOptionalInput(
        map['streetAddress'],
        pulumi.decodeString,
      ),
      surname: pulumi.decodeOptionalInput(map['surname'], pulumi.decodeString),
      usageLocation: pulumi.decodeOptionalInput(
        map['usageLocation'],
        pulumi.decodeString,
      ),
      userPrincipalName: pulumi.decodeOptionalInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
      userType: pulumi.decodeOptionalInput(
        map['userType'],
        pulumi.decodeString,
      ),
    );
  }
}
