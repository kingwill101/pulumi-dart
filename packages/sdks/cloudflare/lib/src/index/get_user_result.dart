// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_organization.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// Lists the betas that the user is participating in.
  final List<String>? betas,

  /// The country in which the user lives.
  final String? country,

  /// Current email address of the user.
  final String? email,

  /// User's first name
  final String? firstName,

  /// Indicates whether user has any business zones
  final bool? hasBusinessZones,

  /// Indicates whether user has any enterprise zones
  final bool? hasEnterpriseZones,

  /// Indicates whether user has any pro zones
  final bool? hasProZones,

  /// Identifier of the user.
  final String? id,

  /// User's last name
  final String? lastName,
  final List<GetUserOrganization>? organizations,

  /// Indicates whether user has been suspended
  final bool? suspended,

  /// User's telephone number
  final String? telephone,

  /// Indicates whether two-factor authentication is enabled for the user account. Does not apply to API authentication.
  final bool? twoFactorAuthenticationEnabled,

  /// Indicates whether two-factor authentication is required by one of the accounts that the user is a member of.
  final bool? twoFactorAuthenticationLocked,

  /// The zipcode or postal code where the user lives.
  final String? zipcode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'betas': ?betas,
      'country': ?country,
      'email': ?email,
      'firstName': ?firstName,
      'hasBusinessZones': ?hasBusinessZones,
      'hasEnterpriseZones': ?hasEnterpriseZones,
      'hasProZones': ?hasProZones,
      'id': ?id,
      'lastName': ?lastName,
      'organizations': ?switch (organizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserOrganization, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'suspended': ?suspended,
      'telephone': ?telephone,
      'twoFactorAuthenticationEnabled': ?twoFactorAuthenticationEnabled,
      'twoFactorAuthenticationLocked': ?twoFactorAuthenticationLocked,
      'zipcode': ?zipcode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      betas: pulumi.decodeOptional(
        map['betas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      country: pulumi.decodeOptional(map['country'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptional(map['firstName'], pulumi.decodeString),
      hasBusinessZones: pulumi.decodeOptional(
        map['hasBusinessZones'],
        pulumi.decodeBool,
      ),
      hasEnterpriseZones: pulumi.decodeOptional(
        map['hasEnterpriseZones'],
        pulumi.decodeBool,
      ),
      hasProZones: pulumi.decodeOptional(map['hasProZones'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastName: pulumi.decodeOptional(map['lastName'], pulumi.decodeString),
      organizations: pulumi.decodeOptional(
        map['organizations'],
        (value) => pulumi.decodeObjectList(value, GetUserOrganization.fromMap),
      ),
      suspended: pulumi.decodeOptional(map['suspended'], pulumi.decodeBool),
      telephone: pulumi.decodeOptional(map['telephone'], pulumi.decodeString),
      twoFactorAuthenticationEnabled: pulumi.decodeOptional(
        map['twoFactorAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      twoFactorAuthenticationLocked: pulumi.decodeOptional(
        map['twoFactorAuthenticationLocked'],
        pulumi.decodeBool,
      ),
      zipcode: pulumi.decodeOptional(map['zipcode'], pulumi.decodeString),
    );
  }
}
