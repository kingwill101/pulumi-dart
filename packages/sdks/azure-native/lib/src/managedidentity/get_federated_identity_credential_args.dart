// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedidentity_get_federated_identity_credential_args_doc}
/// Arguments for getFederatedIdentityCredential.
/// {@endtemplate}
/// {@macro pulumi_managedidentity_get_federated_identity_credential_args_doc}
class const GetFederatedIdentityCredentialArgs({
  /// The name of the federated identity credential resource.
  required final pulumi.Input<String> federatedIdentityCredentialResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the identity resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'federatedIdentityCredentialResourceName':
          federatedIdentityCredentialResourceName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      federatedIdentityCredentialResourceName: pulumi.decodeInput(
        map['federatedIdentityCredentialResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
