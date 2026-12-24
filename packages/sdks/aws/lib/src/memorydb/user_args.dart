// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_authentication_mode.dart';

/// {@template pulumi_memorydb_user_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_memorydb_user_user_args_doc}
class const UserArgs({
  /// Access permissions string used for this user.
  required final pulumi.Input<String> accessString,

  /// Authentication properties for the user. Detailed below.
  required final pulumi.Input<UserAuthenticationMode> authenticationMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the MemoryDB user. Up to 40 characters.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessString': accessString,
      'authenticationMode':
          pulumi.Input.mapInputValue<
            UserAuthenticationMode,
            Map<String, dynamic>
          >(authenticationMode, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessString: pulumi.decodeInput(
        map['accessString'],
        pulumi.decodeString,
      ),
      authenticationMode: pulumi.decodeObjectInput(
        map['authenticationMode'],
        UserAuthenticationMode.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
