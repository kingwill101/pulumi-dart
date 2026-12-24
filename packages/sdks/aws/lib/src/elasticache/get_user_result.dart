// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_authentication_mode.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// String for what access a user possesses within the associated ElastiCache replication groups or clusters.
  final String? accessString,
  final List<GetUserAuthenticationMode>? authenticationModes,
  final String? engine,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? noPasswordRequired,
  final List<String>? passwords,
  final String? region,

  /// Identifier for the user.
  final String? userId,

  /// User name of the user.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessString': ?accessString,
      'authenticationModes': ?switch (authenticationModes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserAuthenticationMode,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'engine': ?engine,
      'id': ?id,
      'noPasswordRequired': ?noPasswordRequired,
      'passwords': ?passwords,
      'region': ?region,
      'userId': ?userId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessString: pulumi.decodeOptional(
        map['accessString'],
        pulumi.decodeString,
      ),
      authenticationModes: pulumi.decodeOptional(
        map['authenticationModes'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserAuthenticationMode.fromMap),
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      noPasswordRequired: pulumi.decodeOptional(
        map['noPasswordRequired'],
        pulumi.decodeBool,
      ),
      passwords: pulumi.decodeOptional(
        map['passwords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
