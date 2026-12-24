// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_authentication_mode.dart';

/// {@template pulumi_elasticache_get_user_get_user_args_doc}
/// Arguments for getUser.
/// {@endtemplate}
/// {@macro pulumi_elasticache_get_user_get_user_args_doc}
class const GetUserArgs({
  /// String for what access a user possesses within the associated ElastiCache replication groups or clusters.
  final pulumi.Input<String?>? accessString,
  final pulumi.Input<List<GetUserAuthenticationMode>?>? authenticationModes,
  final pulumi.Input<String?>? engine,
  final pulumi.Input<bool?>? noPasswordRequired,
  final pulumi.Input<List<String>?>? passwords,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier for the user.
  required final pulumi.Input<String> userId,

  /// User name of the user.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessString': ?accessString,
      'authenticationModes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetUserAuthenticationMode>,
            List<Map<String, dynamic>>
          >(
            authenticationModes,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserAuthenticationMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'engine': ?engine,
      'noPasswordRequired': ?noPasswordRequired,
      'passwords': ?passwords,
      'region': ?region,
      'userId': userId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessString: pulumi.decodeOptionalInput(
        map['accessString'],
        pulumi.decodeString,
      ),
      authenticationModes: pulumi.decodeOptionalInput(
        map['authenticationModes'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserAuthenticationMode.fromMap),
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      noPasswordRequired: pulumi.decodeOptionalInput(
        map['noPasswordRequired'],
        pulumi.decodeBool,
      ),
      passwords: pulumi.decodeOptionalInput(
        map['passwords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
