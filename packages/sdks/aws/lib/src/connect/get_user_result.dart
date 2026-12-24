// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_identity_info.dart';
import 'get_user_phone_config.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// ARN of the User.
  final String? arn,

  /// The identifier of the user account in the directory used for identity management.
  final String? directoryUserId,

  /// The identifier of the hierarchy group for the user.
  final String? hierarchyGroupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A block that contains information about the identity of the user. Documented below.
  final List<GetUserIdentityInfo>? identityInfos,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final String? instanceId,
  final String? name,

  /// A block that contains information about the phone settings for the user. Documented below.
  final List<GetUserPhoneConfig>? phoneConfigs,
  final String? region,

  /// The identifier of the routing profile for the user.
  final String? routingProfileId,

  /// A list of identifiers for the security profiles for the user.
  final List<String>? securityProfileIds,

  /// A map of tags to assign to the User.
  final Map<String, String>? tags,
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'directoryUserId': ?directoryUserId,
      'hierarchyGroupId': ?hierarchyGroupId,
      'id': ?id,
      'identityInfos': ?switch (identityInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserIdentityInfo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'instanceId': ?instanceId,
      'name': ?name,
      'phoneConfigs': ?switch (phoneConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserPhoneConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'routingProfileId': ?routingProfileId,
      'securityProfileIds': ?securityProfileIds,
      'tags': ?tags,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      directoryUserId: pulumi.decodeOptional(
        map['directoryUserId'],
        pulumi.decodeString,
      ),
      hierarchyGroupId: pulumi.decodeOptional(
        map['hierarchyGroupId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityInfos: pulumi.decodeOptional(
        map['identityInfos'],
        (value) => pulumi.decodeObjectList(value, GetUserIdentityInfo.fromMap),
      ),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      phoneConfigs: pulumi.decodeOptional(
        map['phoneConfigs'],
        (value) => pulumi.decodeObjectList(value, GetUserPhoneConfig.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routingProfileId: pulumi.decodeOptional(
        map['routingProfileId'],
        pulumi.decodeString,
      ),
      securityProfileIds: pulumi.decodeOptional(
        map['securityProfileIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
