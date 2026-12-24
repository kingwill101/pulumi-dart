// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognito_identity_provider_identity_provider_args_doc}
/// The set of arguments for IdentityProvider.
/// {@endtemplate}
/// {@macro pulumi_cognito_identity_provider_identity_provider_args_doc}
class const IdentityProviderArgs({
  /// The map of attribute mapping of user pool attributes. [AttributeMapping in AWS API documentation](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_CreateIdentityProvider.html#CognitoUserPools-CreateIdentityProvider-request-AttributeMapping)
  final pulumi.Input<Map<String, String>?>? attributeMapping,

  /// The list of identity providers.
  final pulumi.Input<List<String>?>? idpIdentifiers,

  /// The map of identity details, such as access token
  required final pulumi.Input<Map<String, String>> providerDetails,

  /// The provider name
  required final pulumi.Input<String> providerName,

  /// The provider type.  [See AWS API for valid values](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_CreateIdentityProvider.html#CognitoUserPools-CreateIdentityProvider-request-ProviderType)
  required final pulumi.Input<String> providerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user pool ID
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeMapping': ?attributeMapping,
      'idpIdentifiers': ?idpIdentifiers,
      'providerDetails': providerDetails,
      'providerName': providerName,
      'providerType': providerType,
      'region': ?region,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeMapping: pulumi.decodeOptionalInput(
        map['attributeMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      idpIdentifiers: pulumi.decodeOptionalInput(
        map['idpIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerDetails: pulumi.decodeInput(
        map['providerDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
