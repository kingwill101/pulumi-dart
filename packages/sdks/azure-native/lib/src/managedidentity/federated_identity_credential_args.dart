// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedidentity_federated_identity_credential_args_doc}
/// The set of arguments for FederatedIdentityCredential.
/// {@endtemplate}
/// {@macro pulumi_managedidentity_federated_identity_credential_args_doc}
class const FederatedIdentityCredentialArgs({
  /// The list of audiences that can appear in the issued token.
  required final pulumi.Input<List<String>> audiences,

  /// The name of the federated identity credential resource.
  final pulumi.Input<String?>? federatedIdentityCredentialResourceName,

  /// The URL of the issuer to be trusted.
  required final pulumi.Input<String> issuer,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the identity resource.
  required final pulumi.Input<String> resourceName,

  /// The identifier of the external identity.
  required final pulumi.Input<String> subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audiences': audiences,
      'federatedIdentityCredentialResourceName':
          ?federatedIdentityCredentialResourceName,
      'issuer': issuer,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'subject': subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      federatedIdentityCredentialResourceName: pulumi.decodeOptionalInput(
        map['federatedIdentityCredentialResourceName'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
    );
  }
}
