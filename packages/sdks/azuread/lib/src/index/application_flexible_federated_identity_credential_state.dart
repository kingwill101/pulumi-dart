// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationFlexibleFederatedIdentityCredential resources.
class const ApplicationFlexibleFederatedIdentityCredentialState({
  /// The resource ID of the application for which this federated identity credential should be created. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// The audience that can appear in the external token. This specifies what should be accepted in the `aud` claim of incoming tokens.
  final pulumi.Input<String?>? audience,

  /// The expression to match for claims. See the Preview Documentation for more information.
  final pulumi.Input<String?>? claimsMatchingExpression,

  /// A UUID used to uniquely identify this federated identity credential.
  final pulumi.Input<String?>? credentialId,

  /// A description for the federated identity credential.
  final pulumi.Input<String?>? description,

  /// A unique display name for the federated identity credential. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? displayName,

  /// The URL of the external identity provider, which must match the issuer claim of the external token being exchanged.
  final pulumi.Input<String?>? issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'audience': ?audience,
      'claimsMatchingExpression': ?claimsMatchingExpression,
      'credentialId': ?credentialId,
      'description': ?description,
      'displayName': ?displayName,
      'issuer': ?issuer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      claimsMatchingExpression: pulumi.decodeOptionalInput(
        map['claimsMatchingExpression'],
        pulumi.decodeString,
      ),
      credentialId: pulumi.decodeOptionalInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
    );
  }
}
