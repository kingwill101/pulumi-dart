// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_addresses.dart';
import 'user_emails.dart';
import 'user_external_id.dart';
import 'user_name.dart';
import 'user_phone_numbers.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// Details about the user's address. At most 1 address is allowed. Detailed below.
  final pulumi.Input<UserAddresses?>? addresses,

  /// The name that is typically displayed when the user is referenced.
  final pulumi.Input<String?>? displayName,

  /// Details about the user's email. At most 1 email is allowed. Detailed below.
  final pulumi.Input<UserEmails?>? emails,

  /// A list of identifiers issued to this resource by an external identity provider.
  final pulumi.Input<List<UserExternalId>?>? externalIds,

  /// The globally unique identifier for the identity store that this user is in.
  final pulumi.Input<String?>? identityStoreId,

  /// The user's geographical region or location.
  final pulumi.Input<String?>? locale,

  /// Details about the user's full name. Detailed below.
  final pulumi.Input<UserName?>? name,

  /// An alternate name for the user.
  final pulumi.Input<String?>? nickname,

  /// Details about the user's phone number. At most 1 phone number is allowed. Detailed below.
  final pulumi.Input<UserPhoneNumbers?>? phoneNumbers,

  /// The preferred language of the user.
  final pulumi.Input<String?>? preferredLanguage,

  /// An URL that may be associated with the user.
  final pulumi.Input<String?>? profileUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user's time zone.
  final pulumi.Input<String?>? timezone,

  /// The user's title.
  final pulumi.Input<String?>? title,

  /// The identifier for this user in the identity store.
  final pulumi.Input<String?>? userId,

  /// A unique string used to identify the user. This value can consist of letters, accented characters, symbols, numbers, and punctuation. This value is specified at the time the user is created and stored as an attribute of the user object in the identity store. The limit is 128 characters.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userName,

  /// The current status of the user account.
  final pulumi.Input<String?>? userStatus,

  /// The user type.
  ///
  /// &gt; Unless specified otherwise, all fields can contain up to 1024 characters of free-form text.
  final pulumi.Input<String?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          ?pulumi.Input.mapOptionalInputValue<
            UserAddresses,
            Map<String, dynamic>
          >(addresses, (value) => value.toMap()),
      'displayName': ?displayName,
      'emails':
          ?pulumi.Input.mapOptionalInputValue<UserEmails, Map<String, dynamic>>(
            emails,
            (value) => value.toMap(),
          ),
      'externalIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserExternalId>,
            List<Map<String, dynamic>>
          >(
            externalIds,
            (value) =>
                pulumi.Input.encodeList<UserExternalId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'identityStoreId': ?identityStoreId,
      'locale': ?locale,
      'name':
          ?pulumi.Input.mapOptionalInputValue<UserName, Map<String, dynamic>>(
            name,
            (value) => value.toMap(),
          ),
      'nickname': ?nickname,
      'phoneNumbers':
          ?pulumi.Input.mapOptionalInputValue<
            UserPhoneNumbers,
            Map<String, dynamic>
          >(phoneNumbers, (value) => value.toMap()),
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
      addresses: pulumi.decodeOptionalObjectInput(
        map['addresses'],
        UserAddresses.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      emails: pulumi.decodeOptionalObjectInput(
        map['emails'],
        UserEmails.fromMap,
      ),
      externalIds: pulumi.decodeOptionalInput(
        map['externalIds'],
        (value) => pulumi.decodeObjectList(value, UserExternalId.fromMap),
      ),
      identityStoreId: pulumi.decodeOptionalInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      name: pulumi.decodeOptionalObjectInput(map['name'], UserName.fromMap),
      nickname: pulumi.decodeOptionalInput(
        map['nickname'],
        pulumi.decodeString,
      ),
      phoneNumbers: pulumi.decodeOptionalObjectInput(
        map['phoneNumbers'],
        UserPhoneNumbers.fromMap,
      ),
      preferredLanguage: pulumi.decodeOptionalInput(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      profileUrl: pulumi.decodeOptionalInput(
        map['profileUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      userStatus: pulumi.decodeOptionalInput(
        map['userStatus'],
        pulumi.decodeString,
      ),
      userType: pulumi.decodeOptionalInput(
        map['userType'],
        pulumi.decodeString,
      ),
    );
  }
}
