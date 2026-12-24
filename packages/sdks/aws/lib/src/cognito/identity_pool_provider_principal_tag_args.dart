// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognito_identity_pool_provider_principal_tag_identity_pool_provider_principal_tag_args_doc}
/// The set of arguments for IdentityPoolProviderPrincipalTag.
/// {@endtemplate}
/// {@macro pulumi_cognito_identity_pool_provider_principal_tag_identity_pool_provider_principal_tag_args_doc}
class const IdentityPoolProviderPrincipalTagArgs({
  /// An identity pool ID.
  required final pulumi.Input<String> identityPoolId,

  /// The name of the identity provider.
  required final pulumi.Input<String> identityProviderName,

  /// String to string map of variables.
  final pulumi.Input<Map<String, String>?>? principalTags,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// use default (username and clientID) attribute mappings.
  final pulumi.Input<bool?>? useDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityPoolId': identityPoolId,
      'identityProviderName': identityProviderName,
      'principalTags': ?principalTags,
      'region': ?region,
      'useDefaults': ?useDefaults,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityPoolId: pulumi.decodeInput(
        map['identityPoolId'],
        pulumi.decodeString,
      ),
      identityProviderName: pulumi.decodeInput(
        map['identityProviderName'],
        pulumi.decodeString,
      ),
      principalTags: pulumi.decodeOptionalInput(
        map['principalTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      useDefaults: pulumi.decodeOptionalInput(
        map['useDefaults'],
        pulumi.decodeBool,
      ),
    );
  }
}
