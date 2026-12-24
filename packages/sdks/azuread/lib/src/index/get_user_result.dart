// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUser.
class const GetUserResult({
  /// Whether or not the account is enabled.
  final bool? accountEnabled,

  /// The age group of the user. Supported values are `Adult`, `NotAdult` and `Minor`.
  final String? ageGroup,

  /// A list of telephone numbers for the user.
  final List<String>? businessPhones,

  /// The city in which the user is located.
  final String? city,

  /// The company name which the user is associated. This property can be useful for describing the company that an external user comes from.
  final String? companyName,

  /// Whether consent has been obtained for minors. Supported values are `Granted`, `Denied` and `NotRequired`.
  final String? consentProvidedForMinor,

  /// The cost center associated with the user.
  final String? costCenter,

  /// The country/region in which the user is located, e.g. `US` or `UK`.
  final String? country,

  /// Indicates whether the user account was created as a regular school or work account (`null`), an external account (`Invitation`), a local account for an Azure Active Directory B2C tenant (`LocalAccount`) or self-service sign-up using email verification (`EmailVerified`).
  final String? creationType,

  /// The name for the department in which the user works.
  final String? department,

  /// The display name of the user.
  final String? displayName,

  /// The name of the division in which the user works.
  final String? division,

  /// The hire date of the user, formatted as an RFC3339 date string (e.g. `2018-01-01T01:02:03Z`).
  final String? employeeHireDate,

  /// The employee identifier assigned to the user by the organisation.
  final String? employeeId,

  /// Captures enterprise worker type. For example, Employee, Contractor, Consultant, or Vendor.
  final String? employeeType,

  /// For an external user invited to the tenant, this property represents the invited user's invitation status. Possible values are `PendingAcceptance` or `Accepted`.
  final String? externalUserState,

  /// The fax number of the user.
  final String? faxNumber,

  /// The given name (first name) of the user.
  final String? givenName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of instant message voice over IP (VOIP) session initiation protocol (SIP) addresses for the user.
  final List<String>? imAddresses,

  /// The user’s job title.
  final String? jobTitle,

  /// The SMTP address for the user.
  final String? mail,

  /// The email alias of the user.
  final String? mailNickname,

  /// The object ID of the user's manager.
  final String? managerId,

  /// The primary cellular telephone number for the user.
  final String? mobilePhone,

  /// The object ID of the user.
  final String? objectId,

  /// The office location in the user's place of business.
  final String? officeLocation,

  /// The on-premises distinguished name (DN) of the user, synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesDistinguishedName,

  /// The on-premises FQDN, also called dnsDomainName, synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesDomainName,

  /// The value used to associate an on-premise Active Directory user account with their Azure AD user object.
  final String? onpremisesImmutableId,

  /// The on-premise SAM account name of the user.
  final String? onpremisesSamAccountName,

  /// The on-premises security identifier (SID), synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesSecurityIdentifier,

  /// Whether this user is synchronised from an on-premises directory (`true`), no longer synchronised (`false`), or has never been synchronised (`null`).
  final bool? onpremisesSyncEnabled,

  /// The on-premise user principal name of the user.
  final String? onpremisesUserPrincipalName,

  /// A list of additional email addresses for the user.
  final List<String>? otherMails,

  /// The postal code for the user's postal address. The postal code is specific to the user's country/region. In the United States of America, this attribute contains the ZIP code.
  final String? postalCode,

  /// The user's preferred language, in ISO 639-1 notation.
  final String? preferredLanguage,

  /// List of email addresses for the user that direct to the same mailbox.
  final List<String>? proxyAddresses,

  /// Whether or not the Outlook global address list should include this user.
  final bool? showInAddressList,

  /// The state or province in the user's address.
  final String? state,

  /// The street address of the user's place of business.
  final String? streetAddress,

  /// The user's surname (family name or last name).
  final String? surname,

  /// The usage location of the user.
  final String? usageLocation,

  /// The user principal name (UPN) of the user.
  final String? userPrincipalName,

  /// The user type in the directory. Possible values are `Guest` or `Member`.
  final String? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'displayName': ?displayName,
      'division': ?division,
      'employeeHireDate': ?employeeHireDate,
      'employeeId': ?employeeId,
      'employeeType': ?employeeType,
      'externalUserState': ?externalUserState,
      'faxNumber': ?faxNumber,
      'givenName': ?givenName,
      'id': ?id,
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
      accountEnabled: pulumi.decodeOptional(
        map['accountEnabled'],
        pulumi.decodeBool,
      ),
      ageGroup: pulumi.decodeOptional(map['ageGroup'], pulumi.decodeString),
      businessPhones: pulumi.decodeOptional(
        map['businessPhones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      city: pulumi.decodeOptional(map['city'], pulumi.decodeString),
      companyName: pulumi.decodeOptional(
        map['companyName'],
        pulumi.decodeString,
      ),
      consentProvidedForMinor: pulumi.decodeOptional(
        map['consentProvidedForMinor'],
        pulumi.decodeString,
      ),
      costCenter: pulumi.decodeOptional(map['costCenter'], pulumi.decodeString),
      country: pulumi.decodeOptional(map['country'], pulumi.decodeString),
      creationType: pulumi.decodeOptional(
        map['creationType'],
        pulumi.decodeString,
      ),
      department: pulumi.decodeOptional(map['department'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      division: pulumi.decodeOptional(map['division'], pulumi.decodeString),
      employeeHireDate: pulumi.decodeOptional(
        map['employeeHireDate'],
        pulumi.decodeString,
      ),
      employeeId: pulumi.decodeOptional(map['employeeId'], pulumi.decodeString),
      employeeType: pulumi.decodeOptional(
        map['employeeType'],
        pulumi.decodeString,
      ),
      externalUserState: pulumi.decodeOptional(
        map['externalUserState'],
        pulumi.decodeString,
      ),
      faxNumber: pulumi.decodeOptional(map['faxNumber'], pulumi.decodeString),
      givenName: pulumi.decodeOptional(map['givenName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imAddresses: pulumi.decodeOptional(
        map['imAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jobTitle: pulumi.decodeOptional(map['jobTitle'], pulumi.decodeString),
      mail: pulumi.decodeOptional(map['mail'], pulumi.decodeString),
      mailNickname: pulumi.decodeOptional(
        map['mailNickname'],
        pulumi.decodeString,
      ),
      managerId: pulumi.decodeOptional(map['managerId'], pulumi.decodeString),
      mobilePhone: pulumi.decodeOptional(
        map['mobilePhone'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      officeLocation: pulumi.decodeOptional(
        map['officeLocation'],
        pulumi.decodeString,
      ),
      onpremisesDistinguishedName: pulumi.decodeOptional(
        map['onpremisesDistinguishedName'],
        pulumi.decodeString,
      ),
      onpremisesDomainName: pulumi.decodeOptional(
        map['onpremisesDomainName'],
        pulumi.decodeString,
      ),
      onpremisesImmutableId: pulumi.decodeOptional(
        map['onpremisesImmutableId'],
        pulumi.decodeString,
      ),
      onpremisesSamAccountName: pulumi.decodeOptional(
        map['onpremisesSamAccountName'],
        pulumi.decodeString,
      ),
      onpremisesSecurityIdentifier: pulumi.decodeOptional(
        map['onpremisesSecurityIdentifier'],
        pulumi.decodeString,
      ),
      onpremisesSyncEnabled: pulumi.decodeOptional(
        map['onpremisesSyncEnabled'],
        pulumi.decodeBool,
      ),
      onpremisesUserPrincipalName: pulumi.decodeOptional(
        map['onpremisesUserPrincipalName'],
        pulumi.decodeString,
      ),
      otherMails: pulumi.decodeOptional(
        map['otherMails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      postalCode: pulumi.decodeOptional(map['postalCode'], pulumi.decodeString),
      preferredLanguage: pulumi.decodeOptional(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      proxyAddresses: pulumi.decodeOptional(
        map['proxyAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      showInAddressList: pulumi.decodeOptional(
        map['showInAddressList'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      streetAddress: pulumi.decodeOptional(
        map['streetAddress'],
        pulumi.decodeString,
      ),
      surname: pulumi.decodeOptional(map['surname'], pulumi.decodeString),
      usageLocation: pulumi.decodeOptional(
        map['usageLocation'],
        pulumi.decodeString,
      ),
      userPrincipalName: pulumi.decodeOptional(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
      userType: pulumi.decodeOptional(map['userType'], pulumi.decodeString),
    );
  }
}
