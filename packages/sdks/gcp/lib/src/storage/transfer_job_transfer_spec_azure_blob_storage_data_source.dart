// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_job_transfer_spec_azure_blob_storage_data_source_azure_credentials.dart';
import 'transfer_job_transfer_spec_azure_blob_storage_data_source_federated_identity_config.dart';

class const TransferJobTransferSpecAzureBlobStorageDataSource({
  /// ) Credentials used to authenticate API requests to Azure block. Structure documented below.
  final pulumi.Input<
    TransferJobTransferSpecAzureBlobStorageDataSourceAzureCredentials?
  >?
  azureCredentials,

  /// The container to transfer from the Azure Storage account.`
  required final pulumi.Input<String> container,

  /// ) Full Resource name of a secret in Secret Manager containing [SAS Credentials in JSON form](https://cloud.google.com/storage-transfer/docs/reference/rest/v1/TransferSpec#azureblobstoragedata:~:text=begin%20with%20a%20%27/%27.-,credentialsSecret,-string). Service Agent for Storage Transfer must have permissions to access secret. If credentialsSecret is specified, do not specify azure_credentials.`,
  final pulumi.Input<String?>? credentialsSecret,

  /// Federated identity config of a user registered Azure application. Structure documented below.
  final pulumi.Input<
    TransferJobTransferSpecAzureBlobStorageDataSourceFederatedIdentityConfig?
  >?
  federatedIdentityConfig,

  /// Root path to transfer objects. Must be an empty string or full path name that ends with a '/'. This field is treated as an object prefix. As such, it should generally not begin with a '/'.
  final pulumi.Input<String?>? path,

  /// Service Directory Service to be used as the endpoint for transfers from a customer-managed VPC. Format: `projects/{projectId}/locations/{location}/namespaces/{namespace}/services/{service}`.
  final pulumi.Input<String?>? privateNetworkService,

  /// The name of the Azure Storage account.
  required final pulumi.Input<String> storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecAzureBlobStorageDataSourceAzureCredentials,
            Map<String, dynamic>
          >(azureCredentials, (value) => value.toMap()),
      'container': container,
      'credentialsSecret': ?credentialsSecret,
      'federatedIdentityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecAzureBlobStorageDataSourceFederatedIdentityConfig,
            Map<String, dynamic>
          >(federatedIdentityConfig, (value) => value.toMap()),
      'path': ?path,
      'privateNetworkService': ?privateNetworkService,
      'storageAccount': storageAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureCredentials: pulumi.decodeOptionalObjectInput(
        map['azureCredentials'],
        TransferJobTransferSpecAzureBlobStorageDataSourceAzureCredentials
            .fromMap,
      ),
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      credentialsSecret: pulumi.decodeOptionalInput(
        map['credentialsSecret'],
        pulumi.decodeString,
      ),
      federatedIdentityConfig: pulumi.decodeOptionalObjectInput(
        map['federatedIdentityConfig'],
        TransferJobTransferSpecAzureBlobStorageDataSourceFederatedIdentityConfig
            .fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      privateNetworkService: pulumi.decodeOptionalInput(
        map['privateNetworkService'],
        pulumi.decodeString,
      ),
      storageAccount: pulumi.decodeInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
