// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_address.dart';
import 'get_user_alternate_identifier.dart';
import 'get_user_email.dart';
import 'get_user_external_id.dart';
import 'get_user_name.dart';
import 'get_user_phone_number.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// List of details about the user's address.
  final List<GetUserAddress>? addresses,
  final GetUserAlternateIdentifier? alternateIdentifier,

  /// The name that is typically displayed when the user is referenced.
  final String? displayName,

  /// List of details about the user's email.
  final List<GetUserEmail>? emails,

  /// List of identifiers issued to this resource by an external identity provider.
  final List<GetUserExternalId>? externalIds,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? identityStoreId,

  /// The user's geographical region or location.
  final String? locale,

  /// Details about the user's full name.
  final List<GetUserName>? names,

  /// An alternate name for the user.
  final String? nickname,

  /// List of details about the user's phone number.
  final List<GetUserPhoneNumber>? phoneNumbers,

  /// The preferred language of the user.
  final String? preferredLanguage,

  /// An URL that may be associated with the user.
  final String? profileUrl,

  /// The region of the address.
  final String? region,

  /// The user's time zone.
  final String? timezone,

  /// The user's title.
  final String? title,
  final String? userId,

  /// User's user name value.
  final String? userName,

  /// The current status of the user account.
  final String? userStatus,

  /// The user type.
  final String? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?switch (addresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserAddress, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'alternateIdentifier': ?alternateIdentifier?.toMap(),
      'displayName': ?displayName,
      'emails': ?switch (emails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserEmail, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'externalIds': ?switch (externalIds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserExternalId, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identityStoreId': ?identityStoreId,
      'locale': ?locale,
      'names': ?switch (names) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserName, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nickname': ?nickname,
      'phoneNumbers': ?switch (phoneNumbers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserPhoneNumber, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'preferredLanguage': ?preferredLanguage,
      'profileUrl': ?profileUrl,
      'region': ?region,
      'timezone': ?timezone,
      'title': ?title,
      'userId': ?userId,
      'userName': ?userName,
      'userStatus': ?userStatus,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptional(
        map['addresses'],
        (value) => pulumi.decodeObjectList(value, GetUserAddress.fromMap),
      ),
      alternateIdentifier: pulumi.decodeNullableObject(
        map['alternateIdentifier'],
        GetUserAlternateIdentifier.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      emails: pulumi.decodeOptional(
        map['emails'],
        (value) => pulumi.decodeObjectList(value, GetUserEmail.fromMap),
      ),
      externalIds: pulumi.decodeOptional(
        map['externalIds'],
        (value) => pulumi.decodeObjectList(value, GetUserExternalId.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityStoreId: pulumi.decodeOptional(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptional(map['locale'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeObjectList(value, GetUserName.fromMap),
      ),
      nickname: pulumi.decodeOptional(map['nickname'], pulumi.decodeString),
      phoneNumbers: pulumi.decodeOptional(
        map['phoneNumbers'],
        (value) => pulumi.decodeObjectList(value, GetUserPhoneNumber.fromMap),
      ),
      preferredLanguage: pulumi.decodeOptional(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      profileUrl: pulumi.decodeOptional(map['profileUrl'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      timezone: pulumi.decodeOptional(map['timezone'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
      userStatus: pulumi.decodeOptional(map['userStatus'], pulumi.decodeString),
      userType: pulumi.decodeOptional(map['userType'], pulumi.decodeString),
    );
  }
}
