// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flux_configuration_blob_storage_managed_identity.dart';
import 'flux_configuration_blob_storage_service_principal.dart';

class const FluxConfigurationBlobStorage({
  /// Specifies the account key (shared key) to access the storage account.
  final pulumi.Input<String?>? accountKey,

  /// Specifies the Azure Blob container ID.
  required final pulumi.Input<String> containerId,

  /// Specifies the name of a local secret on the Kubernetes cluster to use as the authentication secret rather than the managed or user-provided configuration secrets.
  final pulumi.Input<String?>? localAuthReference,

  /// A `managedIdentity` block as defined below.
  final pulumi.Input<FluxConfigurationBlobStorageManagedIdentity?>?
  managedIdentity,

  /// Specifies the shared access token to access the storage container.
  final pulumi.Input<String?>? sasToken,

  /// A `servicePrincipal` block as defined below.
  final pulumi.Input<FluxConfigurationBlobStorageServicePrincipal?>?
  servicePrincipal,

  /// Specifies the interval at which to re-reconcile the cluster Azure Blob source with the remote.
  final pulumi.Input<int?>? syncIntervalInSeconds,

  /// Specifies the maximum time to attempt to reconcile the cluster Azure Blob source with the remote.
  final pulumi.Input<int?>? timeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'containerId': containerId,
      'localAuthReference': ?localAuthReference,
      'managedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            FluxConfigurationBlobStorageManagedIdentity,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
      'sasToken': ?sasToken,
      'servicePrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            FluxConfigurationBlobStorageServicePrincipal,
            Map<String, dynamic>
          >(servicePrincipal, (value) => value.toMap()),
      'syncIntervalInSeconds': ?syncIntervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      containerId: pulumi.decodeInput(map['containerId'], pulumi.decodeString),
      localAuthReference: pulumi.decodeOptionalInput(
        map['localAuthReference'],
        pulumi.decodeString,
      ),
      managedIdentity: pulumi.decodeOptionalObjectInput(
        map['managedIdentity'],
        FluxConfigurationBlobStorageManagedIdentity.fromMap,
      ),
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeOptionalObjectInput(
        map['servicePrincipal'],
        FluxConfigurationBlobStorageServicePrincipal.fromMap,
      ),
      syncIntervalInSeconds: pulumi.decodeOptionalInput(
        map['syncIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
