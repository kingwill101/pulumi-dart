// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_smb_credentials_response.dart';

/// The properties of SMB share endpoint.
class const SmbMountEndpointPropertiesResponse({
  /// The Azure Key Vault secret URIs which store the required credentials to access the SMB share.
  final pulumi.Input<AzureKeyVaultSmbCredentialsResponse?>? credentials,

  /// A description for the Endpoint.
  final pulumi.Input<String?>? description,

  /// The Endpoint resource type.
  /// Expected value is 'SmbMount'.
  required final pulumi.Input<String> endpointType,

  /// The host name or IP address of the server exporting the file system.
  required final pulumi.Input<String> host,

  /// The provisioning state of this resource.
  required final pulumi.Input<String> provisioningState,

  /// The name of the SMB share being exported from the server.
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSmbCredentialsResponse,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'description': ?description,
      'endpointType': endpointType,
      'host': host,
      'provisioningState': provisioningState,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        AzureKeyVaultSmbCredentialsResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
