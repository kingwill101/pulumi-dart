// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// ID of the Directory that's associated with the user.
  final pulumi.Input<String?>? directoryId,

  /// Distinguished name of the user.
  final pulumi.Input<String?>? distinguishedName,

  /// Email address of the user.
  final pulumi.Input<String?>? emailAddress,

  /// Whether the user is active.
  final pulumi.Input<bool?>? enabled,

  /// First name of the user.
  final pulumi.Input<String?>? givenName,

  /// Realm of the user.
  final pulumi.Input<String?>? realm,

  /// Region where the user is managed. Defaults to the provider region.
  final pulumi.Input<String?>? region,

  /// SAM account name of the user. Must contain only word characters, hyphens, and periods.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? samAccountName,

  /// Unique Security identifier (SID) of the user.
  final pulumi.Input<String?>? sid,

  /// Last name of the user.
  final pulumi.Input<String?>? surname,

  /// User principal name of the user.
  final pulumi.Input<String?>? userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': ?directoryId,
      'distinguishedName': ?distinguishedName,
      'emailAddress': ?emailAddress,
      'enabled': ?enabled,
      'givenName': ?givenName,
      'realm': ?realm,
      'region': ?region,
      'samAccountName': ?samAccountName,
      'sid': ?sid,
      'surname': ?surname,
      'userPrincipalName': ?userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      distinguishedName: pulumi.decodeOptionalInput(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      givenName: pulumi.decodeOptionalInput(
        map['givenName'],
        pulumi.decodeString,
      ),
      realm: pulumi.decodeOptionalInput(map['realm'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samAccountName: pulumi.decodeOptionalInput(
        map['samAccountName'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
      surname: pulumi.decodeOptionalInput(map['surname'], pulumi.decodeString),
      userPrincipalName: pulumi.decodeOptionalInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
