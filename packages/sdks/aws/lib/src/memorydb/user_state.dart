// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_authentication_mode.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// Access permissions string used for this user.
  final pulumi.Input<String?>? accessString,

  /// ARN of the user.
  /// * `authentication_mode[0].password_count` - Number of passwords belonging to the user if `type` is set to `password`.
  final pulumi.Input<String?>? arn,

  /// Authentication properties for the user. Detailed below.
  final pulumi.Input<UserAuthenticationMode?>? authenticationMode,

  /// Minimum engine version supported for the user.
  final pulumi.Input<String?>? minimumEngineVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Name of the MemoryDB user. Up to 40 characters.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessString': ?accessString,
      'arn': ?arn,
      'authenticationMode':
          ?pulumi.Input.mapOptionalInputValue<
            UserAuthenticationMode,
            Map<String, dynamic>
          >(authenticationMode, (value) => value.toMap()),
      'minimumEngineVersion': ?minimumEngineVersion,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessString: pulumi.decodeOptionalInput(
        map['accessString'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authenticationMode: pulumi.decodeOptionalObjectInput(
        map['authenticationMode'],
        UserAuthenticationMode.fromMap,
      ),
      minimumEngineVersion: pulumi.decodeOptionalInput(
        map['minimumEngineVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
