// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognito_get_identity_pool_get_identity_pool_args_doc}
/// Arguments for getIdentityPool.
/// {@endtemplate}
/// {@macro pulumi_cognito_get_identity_pool_get_identity_pool_args_doc}
class const GetIdentityPoolArgs({
  /// The Cognito Identity Pool name.
  required final pulumi.Input<String> identityPoolName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assigned to the Identity Pool.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityPoolName': identityPoolName,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityPoolName: pulumi.decodeInput(
        map['identityPoolName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
