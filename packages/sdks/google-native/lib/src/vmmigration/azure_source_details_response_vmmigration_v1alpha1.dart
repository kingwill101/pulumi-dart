// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_secret_credentials_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';

/// AzureSourceDetails message describes a specific source details for the Azure source type.
class const AzureSourceDetailsResponseVmmigrationV1alpha1({
  /// Immutable. The Azure location (region) that the source VMs will be migrated from.
  required final pulumi.Input<String> azureLocation,

  /// Azure Credentials using tenant ID, client ID and secret.
  required final pulumi.Input<
    ClientSecretCredentialsResponseVmmigrationV1alpha1
  >
  clientSecretCreds,

  /// Provides details on the state of the Source in case of an error.
  required final pulumi.Input<StatusResponseVmmigrationV1alpha1> error,

  /// User specified tags to add to every M2VM generated resource in Azure. These tags will be set in addition to the default tags that are set as part of the migration process. The tags must not begin with the reserved prefix `m4ce` or `m2vm`.
  required final pulumi.Input<Map<String, String>> migrationResourcesUserTags,

  /// The ID of the Azure resource group that contains all resources related to the migration process of this source.
  required final pulumi.Input<String> resourceGroupId,

  /// State of the source as determined by the health check.
  required final pulumi.Input<String> state,

  /// Immutable. Azure subscription ID.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLocation': azureLocation,
      'clientSecretCreds':
          pulumi.Input.mapInputValue<
            ClientSecretCredentialsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(clientSecretCreds, (value) => value.toMap()),
      'error':
          pulumi.Input.mapInputValue<
            StatusResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'migrationResourcesUserTags': migrationResourcesUserTags,
      'resourceGroupId': resourceGroupId,
      'state': state,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLocation: pulumi.decodeInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      clientSecretCreds: pulumi.decodeObjectInput(
        map['clientSecretCreds'],
        ClientSecretCredentialsResponseVmmigrationV1alpha1.fromMap,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      migrationResourcesUserTags: pulumi.decodeInput(
        map['migrationResourcesUserTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupId: pulumi.decodeInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
