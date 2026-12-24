// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_identity_info.dart';
import 'user_phone_config.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// ARN of the user.
  final pulumi.Input<String?>? arn,

  /// The identifier of the user account in the directory used for identity management. If Amazon Connect cannot access the directory, you can specify this identifier to authenticate users. If you include the identifier, we assume that Amazon Connect cannot access the directory. Otherwise, the identity information is used to authenticate users from your directory. This parameter is required if you are using an existing directory for identity management in Amazon Connect when Amazon Connect cannot access your directory to authenticate users. If you are using SAML for identity management and include this parameter, an error is returned.
  final pulumi.Input<String?>? directoryUserId,

  /// The identifier of the hierarchy group for the user.
  final pulumi.Input<String?>? hierarchyGroupId,

  /// A block that contains information about the identity of the user. Documented below.
  final pulumi.Input<UserIdentityInfo?>? identityInfo,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// The user name for the account. For instances not using SAML for identity management, the user name can include up to 20 characters. If you are using SAML for identity management, the user name can include up to 64 characters from `[a-zA-Z0-9_-.\@]+`.
  final pulumi.Input<String?>? name,

  /// The password for the user account. A password is required if you are using Amazon Connect for identity management. Otherwise, it is an error to include a password.
  final pulumi.Input<String?>? password,

  /// A block that contains information about the phone settings for the user. Documented below.
  final pulumi.Input<UserPhoneConfig?>? phoneConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The identifier of the routing profile for the user.
  final pulumi.Input<String?>? routingProfileId,

  /// A list of identifiers for the security profiles for the user. Specify a minimum of 1 and maximum of 10 security profile IDs. For more information, see [Best Practices for Security Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-best-practices.html) in the Amazon Connect Administrator Guide.
  final pulumi.Input<List<String>?>? securityProfileIds,

  /// Tags to apply to the user. If configured with a provider
  /// `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The identifier for the user.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'directoryUserId': ?directoryUserId,
      'hierarchyGroupId': ?hierarchyGroupId,
      'identityInfo':
          ?pulumi.Input.mapOptionalInputValue<
            UserIdentityInfo,
            Map<String, dynamic>
          >(identityInfo, (value) => value.toMap()),
      'instanceId': ?instanceId,
      'name': ?name,
      'password': ?password,
      'phoneConfig':
          ?pulumi.Input.mapOptionalInputValue<
            UserPhoneConfig,
            Map<String, dynamic>
          >(phoneConfig, (value) => value.toMap()),
      'region': ?region,
      'routingProfileId': ?routingProfileId,
      'securityProfileIds': ?securityProfileIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      directoryUserId: pulumi.decodeOptionalInput(
        map['directoryUserId'],
        pulumi.decodeString,
      ),
      hierarchyGroupId: pulumi.decodeOptionalInput(
        map['hierarchyGroupId'],
        pulumi.decodeString,
      ),
      identityInfo: pulumi.decodeOptionalObjectInput(
        map['identityInfo'],
        UserIdentityInfo.fromMap,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      phoneConfig: pulumi.decodeOptionalObjectInput(
        map['phoneConfig'],
        UserPhoneConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingProfileId: pulumi.decodeOptionalInput(
        map['routingProfileId'],
        pulumi.decodeString,
      ),
      securityProfileIds: pulumi.decodeOptionalInput(
        map['securityProfileIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
