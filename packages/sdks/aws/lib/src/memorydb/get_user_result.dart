// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_authentication_mode.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// Access permissions string used for this user.
  final String? accessString,

  /// ARN of the user.
  final String? arn,

  /// Authentication properties for the user.
  final List<GetUserAuthenticationMode>? authenticationModes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Minimum engine version supported for the user.
  final String? minimumEngineVersion,
  final String? region,

  /// Map of tags assigned to the user.
  final Map<String, String>? tags,
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessString': ?accessString,
      'arn': ?arn,
      'authenticationModes': ?switch (authenticationModes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserAuthenticationMode,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'minimumEngineVersion': ?minimumEngineVersion,
      'region': ?region,
      'tags': ?tags,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessString: pulumi.decodeOptional(
        map['accessString'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authenticationModes: pulumi.decodeOptional(
        map['authenticationModes'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserAuthenticationMode.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minimumEngineVersion: pulumi.decodeOptional(
        map['minimumEngineVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
