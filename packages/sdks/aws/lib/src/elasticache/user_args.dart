// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_authentication_mode.dart';

/// {@template pulumi_elasticache_user_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_elasticache_user_user_args_doc}
class const UserArgs({
  /// Access permissions string used for this user. See [Specifying Permissions Using an Access String](https://docs.aws.amazon.com/AmazonElastiCache/latest/red-ug/Clusters.RBAC.html#Access-string) for more details.
  required final pulumi.Input<String> accessString,

  /// Denotes the user's authentication properties. Detailed below.
  final pulumi.Input<UserAuthenticationMode?>? authenticationMode,

  /// The current supported values are `redis`, `valkey` (case insensitive).
  required final pulumi.Input<String> engine,

  /// Indicates a password is not required for this user.
  final pulumi.Input<bool?>? noPasswordRequired,

  /// Passwords used for this user. You can create up to two passwords for each user.
  final pulumi.Input<List<String>?>? passwords,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Write-only password for this user. This argument is not stored in state. Conflicts with `passwords` and `authenticationMode`. If set, requires `passwordsWoVersion` to be set.
  final pulumi.Input<String?>? passwordsWo,

  /// Required when `passwordsWo` is set. Changing this value triggers an update to `passwordsWo`.
  final pulumi.Input<int?>? passwordsWoVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of tags to be added to this resource. A tag is a key-value pair.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the user.
  required final pulumi.Input<String> userId,

  /// The username of the user. For IAM authentication, this value must match `userId`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessString': accessString,
      'authenticationMode':
          ?pulumi.Input.mapOptionalInputValue<
            UserAuthenticationMode,
            Map<String, dynamic>
          >(authenticationMode, (value) => value.toMap()),
      'engine': engine,
      'noPasswordRequired': ?noPasswordRequired,
      'passwords': ?passwords,
      'passwordsWo': ?passwordsWo,
      'passwordsWoVersion': ?passwordsWoVersion,
      'region': ?region,
      'tags': ?tags,
      'userId': userId,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessString: pulumi.decodeInput(
        map['accessString'],
        pulumi.decodeString,
      ),
      authenticationMode: pulumi.decodeOptionalObjectInput(
        map['authenticationMode'],
        UserAuthenticationMode.fromMap,
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      noPasswordRequired: pulumi.decodeOptionalInput(
        map['noPasswordRequired'],
        pulumi.decodeBool,
      ),
      passwords: pulumi.decodeOptionalInput(
        map['passwords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      passwordsWo: pulumi.decodeOptionalInput(
        map['passwordsWo'],
        pulumi.decodeString,
      ),
      passwordsWoVersion: pulumi.decodeOptionalInput(
        map['passwordsWoVersion'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
