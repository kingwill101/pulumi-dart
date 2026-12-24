// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IdentityProvider resources.
class const IdentityProviderState({
  /// The map of attribute mapping of user pool attributes. [AttributeMapping in AWS API documentation](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_CreateIdentityProvider.html#CognitoUserPools-CreateIdentityProvider-request-AttributeMapping)
  final pulumi.Input<Map<String, String>?>? attributeMapping,

  /// The list of identity providers.
  final pulumi.Input<List<String>?>? idpIdentifiers,

  /// The map of identity details, such as access token
  final pulumi.Input<Map<String, String>?>? providerDetails,

  /// The provider name
  final pulumi.Input<String?>? providerName,

  /// The provider type.  [See AWS API for valid values](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_CreateIdentityProvider.html#CognitoUserPools-CreateIdentityProvider-request-ProviderType)
  final pulumi.Input<String?>? providerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user pool ID
  final pulumi.Input<String?>? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeMapping': ?attributeMapping,
      'idpIdentifiers': ?idpIdentifiers,
      'providerDetails': ?providerDetails,
      'providerName': ?providerName,
      'providerType': ?providerType,
      'region': ?region,
      'userPoolId': ?userPoolId,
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
      providerDetails: pulumi.decodeOptionalInput(
        map['providerDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
