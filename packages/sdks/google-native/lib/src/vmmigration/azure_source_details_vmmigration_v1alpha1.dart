// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_secret_credentials_vmmigration_v1alpha1.dart';

/// AzureSourceDetails message describes a specific source details for the Azure source type.
class const AzureSourceDetailsVmmigrationV1alpha1({
  /// Immutable. The Azure location (region) that the source VMs will be migrated from.
  final pulumi.Input<String?>? azureLocation,

  /// Azure Credentials using tenant ID, client ID and secret.
  final pulumi.Input<ClientSecretCredentialsVmmigrationV1alpha1?>?
  clientSecretCreds,

  /// User specified tags to add to every M2VM generated resource in Azure. These tags will be set in addition to the default tags that are set as part of the migration process. The tags must not begin with the reserved prefix `m4ce` or `m2vm`.
  final pulumi.Input<Map<String, String>?>? migrationResourcesUserTags,

  /// Immutable. Azure subscription ID.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLocation': ?azureLocation,
      'clientSecretCreds':
          ?pulumi.Input.mapOptionalInputValue<
            ClientSecretCredentialsVmmigrationV1alpha1,
            Map<String, dynamic>
          >(clientSecretCreds, (value) => value.toMap()),
      'migrationResourcesUserTags': ?migrationResourcesUserTags,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      clientSecretCreds: pulumi.decodeOptionalObjectInput(
        map['clientSecretCreds'],
        ClientSecretCredentialsVmmigrationV1alpha1.fromMap,
      ),
      migrationResourcesUserTags: pulumi.decodeOptionalInput(
        map['migrationResourcesUserTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
