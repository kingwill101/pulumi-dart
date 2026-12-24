// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_users_user_address.dart';
import 'get_users_user_email.dart';
import 'get_users_user_external_id.dart';
import 'get_users_user_name.dart';
import 'get_users_user_phone_number.dart';

class const GetUsersUser({
  /// List of details about the user's address.
  required final pulumi.Input<List<GetUsersUserAddress>> addresses,

  /// Name that is typically displayed when the user is referenced.
  required final pulumi.Input<String> displayName,

  /// List of details about the user's email.
  required final pulumi.Input<List<GetUsersUserEmail>> emails,

  /// List of identifiers issued to this resource by an external identity provider.
  required final pulumi.Input<List<GetUsersUserExternalId>> externalIds,

  /// Identity Store ID associated with the Single Sign-On Instance.
  required final pulumi.Input<String> identityStoreId,

  /// User's geographical region or location.
  required final pulumi.Input<String> locale,

  /// Details about the user's full name.
  required final pulumi.Input<List<GetUsersUserName>> names,

  /// An alternate name for the user.
  required final pulumi.Input<String> nickname,

  /// List of details about the user's phone number.
  required final pulumi.Input<List<GetUsersUserPhoneNumber>> phoneNumbers,

  /// Preferred language of the user.
  required final pulumi.Input<String> preferredLanguage,

  /// An URL that may be associated with the user.
  required final pulumi.Input<String> profileUrl,

  /// User's time zone.
  required final pulumi.Input<String> timezone,

  /// User's title.
  required final pulumi.Input<String> title,

  /// Identifier of the user in the Identity Store.
  required final pulumi.Input<String> userId,

  /// User's user name value.
  required final pulumi.Input<String> userName,

  /// Current status of the user account.
  required final pulumi.Input<String> userStatus,

  /// User type.
  required final pulumi.Input<String> userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          pulumi.Input.mapInputValue<
            List<GetUsersUserAddress>,
            List<Map<String, dynamic>>
          >(
            addresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetUsersUserAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': displayName,
      'emails':
          pulumi.Input.mapInputValue<
            List<GetUsersUserEmail>,
            List<Map<String, dynamic>>
          >(
            emails,
            (value) =>
                pulumi.Input.encodeList<
                  GetUsersUserEmail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalIds':
          pulumi.Input.mapInputValue<
            List<GetUsersUserExternalId>,
            List<Map<String, dynamic>>
          >(
            externalIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetUsersUserExternalId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identityStoreId': identityStoreId,
      'locale': locale,
      'names':
          pulumi.Input.mapInputValue<
            List<GetUsersUserName>,
            List<Map<String, dynamic>>
          >(
            names,
            (value) =>
                pulumi.Input.encodeList<GetUsersUserName, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'nickname': nickname,
      'phoneNumbers':
          pulumi.Input.mapInputValue<
            List<GetUsersUserPhoneNumber>,
            List<Map<String, dynamic>>
          >(
            phoneNumbers,
            (value) =>
                pulumi.Input.encodeList<
                  GetUsersUserPhoneNumber,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preferredLanguage': preferredLanguage,
      'profileUrl': profileUrl,
      'timezone': timezone,
      'title': title,
      'userId': userId,
      'userName': userName,
      'userStatus': userStatus,
      'userType': userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeInput(
        map['addresses'],
        (value) => pulumi.decodeObjectList(value, GetUsersUserAddress.fromMap),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      emails: pulumi.decodeInput(
        map['emails'],
        (value) => pulumi.decodeObjectList(value, GetUsersUserEmail.fromMap),
      ),
      externalIds: pulumi.decodeInput(
        map['externalIds'],
        (value) =>
            pulumi.decodeObjectList(value, GetUsersUserExternalId.fromMap),
      ),
      identityStoreId: pulumi.decodeInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeInput(map['locale'], pulumi.decodeString),
      names: pulumi.decodeInput(
        map['names'],
        (value) => pulumi.decodeObjectList(value, GetUsersUserName.fromMap),
      ),
      nickname: pulumi.decodeInput(map['nickname'], pulumi.decodeString),
      phoneNumbers: pulumi.decodeInput(
        map['phoneNumbers'],
        (value) =>
            pulumi.decodeObjectList(value, GetUsersUserPhoneNumber.fromMap),
      ),
      preferredLanguage: pulumi.decodeInput(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      profileUrl: pulumi.decodeInput(map['profileUrl'], pulumi.decodeString),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
      userStatus: pulumi.decodeInput(map['userStatus'], pulumi.decodeString),
      userType: pulumi.decodeInput(map['userType'], pulumi.decodeString),
    );
  }
}
