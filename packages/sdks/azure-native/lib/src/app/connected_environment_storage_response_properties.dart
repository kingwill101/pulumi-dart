// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_properties_response.dart';
import 'smb_storage_response.dart';

/// Storage properties
class const ConnectedEnvironmentStorageResponseProperties({
  /// Azure file properties
  final pulumi.Input<AzureFilePropertiesResponse?>? azureFile,

  /// Any errors that occurred during deployment or deployment validation
  required final pulumi.Input<String> deploymentErrors,

  /// Provisioning state of the storage.
  required final pulumi.Input<String> provisioningState,

  /// SMB storage properties
  final pulumi.Input<SmbStorageResponse?>? smb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFilePropertiesResponse,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'deploymentErrors': deploymentErrors,
      'provisioningState': provisioningState,
      'smb':
          ?pulumi.Input.mapOptionalInputValue<
            SmbStorageResponse,
            Map<String, dynamic>
          >(smb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFilePropertiesResponse.fromMap,
      ),
      deploymentErrors: pulumi.decodeInput(
        map['deploymentErrors'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      smb: pulumi.decodeOptionalObjectInput(
        map['smb'],
        SmbStorageResponse.fromMap,
      ),
    );
  }
}
