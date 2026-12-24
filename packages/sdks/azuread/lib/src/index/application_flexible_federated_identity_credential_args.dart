// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_flexible_federated_identity_credential_application_flexible_federated_identity_credential_args_doc}
/// The set of arguments for ApplicationFlexibleFederatedIdentityCredential.
/// {@endtemplate}
/// {@macro pulumi_index_application_flexible_federated_identity_credential_application_flexible_federated_identity_credential_args_doc}
class const ApplicationFlexibleFederatedIdentityCredentialArgs({
  /// The resource ID of the application for which this federated identity credential should be created. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// The audience that can appear in the external token. This specifies what should be accepted in the `aud` claim of incoming tokens.
  required final pulumi.Input<String> audience,

  /// The expression to match for claims. See the Preview Documentation for more information.
  required final pulumi.Input<String> claimsMatchingExpression,

  /// A description for the federated identity credential.
  final pulumi.Input<String?>? description,

  /// A unique display name for the federated identity credential. Changing this forces a new resource to be created.
  required final pulumi.Input<String> displayName,

  /// The URL of the external identity provider, which must match the issuer claim of the external token being exchanged.
  required final pulumi.Input<String> issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'audience': audience,
      'claimsMatchingExpression': claimsMatchingExpression,
      'description': ?description,
      'displayName': displayName,
      'issuer': issuer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      claimsMatchingExpression: pulumi.decodeInput(
        map['claimsMatchingExpression'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
    );
  }
}
