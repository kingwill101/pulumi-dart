// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_organization.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// Lists the betas that the user is participating in.
  final pulumi.Input<List<String>?>? betas,

  /// The country in which the user lives.
  final pulumi.Input<String?>? country,

  /// Current email address of the user.
  final pulumi.Input<String?>? email,

  /// User's first name
  final pulumi.Input<String?>? firstName,

  /// Indicates whether user has any business zones
  final pulumi.Input<bool?>? hasBusinessZones,

  /// Indicates whether user has any enterprise zones
  final pulumi.Input<bool?>? hasEnterpriseZones,

  /// Indicates whether user has any pro zones
  final pulumi.Input<bool?>? hasProZones,

  /// User's last name
  final pulumi.Input<String?>? lastName,
  final pulumi.Input<List<UserOrganization>?>? organizations,

  /// Indicates whether user has been suspended
  final pulumi.Input<bool?>? suspended,

  /// User's telephone number
  final pulumi.Input<String?>? telephone,

  /// Indicates whether two-factor authentication is enabled for the user account. Does not apply to API authentication.
  final pulumi.Input<bool?>? twoFactorAuthenticationEnabled,

  /// Indicates whether two-factor authentication is required by one of the accounts that the user is a member of.
  final pulumi.Input<bool?>? twoFactorAuthenticationLocked,

  /// The zipcode or postal code where the user lives.
  final pulumi.Input<String?>? zipcode,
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
      'lastName': ?lastName,
      'organizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserOrganization>,
            List<Map<String, dynamic>>
          >(
            organizations,
            (value) =>
                pulumi.Input.encodeList<UserOrganization, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'suspended': ?suspended,
      'telephone': ?telephone,
      'twoFactorAuthenticationEnabled': ?twoFactorAuthenticationEnabled,
      'twoFactorAuthenticationLocked': ?twoFactorAuthenticationLocked,
      'zipcode': ?zipcode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      betas: pulumi.decodeOptionalInput(
        map['betas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      hasBusinessZones: pulumi.decodeOptionalInput(
        map['hasBusinessZones'],
        pulumi.decodeBool,
      ),
      hasEnterpriseZones: pulumi.decodeOptionalInput(
        map['hasEnterpriseZones'],
        pulumi.decodeBool,
      ),
      hasProZones: pulumi.decodeOptionalInput(
        map['hasProZones'],
        pulumi.decodeBool,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      organizations: pulumi.decodeOptionalInput(
        map['organizations'],
        (value) => pulumi.decodeObjectList(value, UserOrganization.fromMap),
      ),
      suspended: pulumi.decodeOptionalInput(
        map['suspended'],
        pulumi.decodeBool,
      ),
      telephone: pulumi.decodeOptionalInput(
        map['telephone'],
        pulumi.decodeString,
      ),
      twoFactorAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['twoFactorAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      twoFactorAuthenticationLocked: pulumi.decodeOptionalInput(
        map['twoFactorAuthenticationLocked'],
        pulumi.decodeBool,
      ),
      zipcode: pulumi.decodeOptionalInput(map['zipcode'], pulumi.decodeString),
    );
  }
}
