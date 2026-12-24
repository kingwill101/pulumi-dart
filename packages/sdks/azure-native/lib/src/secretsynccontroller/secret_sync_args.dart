// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_common_types_extended_location.dart';
import 'kubernetes_secret_object_mapping.dart';

/// {@template pulumi_secretsynccontroller_secret_sync_args_doc}
/// The set of arguments for SecretSync.
/// {@endtemplate}
/// {@macro pulumi_secretsynccontroller_secret_sync_args_doc}
class const SecretSyncArgs({
  /// The complex type of the extended location.
  final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation?>?
  extendedLocation,

  /// ForceSynchronization can be used to force the secret synchronization. The secret synchronization is triggered by changing the value in this field. This field is not used to resolve synchronization conflicts.
  final pulumi.Input<String?>? forceSynchronization,

  /// Type specifies the type of the Kubernetes secret object, e.g. "Opaque" or"kubernetes.io/tls". The controller must have permission to create secrets of the specified type.
  required final pulumi.Input<dynamic> kubernetesSecretType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// An array of SecretObjectData that maps secret data from the external secret provider to the Kubernetes secret. Each entry specifies the source secret in the external provider and the corresponding key in the Kubernetes secret.
  required final pulumi.Input<List<KubernetesSecretObjectMapping>>
  objectSecretMapping,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SecretProviderClassName specifies the name of the SecretProviderClass resource, which contains the information needed to access the cloud provider secret store.
  required final pulumi.Input<String> secretProviderClassName,

  /// The name of the SecretSync
  final pulumi.Input<String?>? secretSyncName,

  /// ServiceAccountName specifies the name of the service account used to access the cloud provider secret store. The audience field in the service account token must be passed as parameter in the controller configuration. The audience is used when requesting a token from the API server for the service account; the supported audiences are defined by each provider.
  required final pulumi.Input<String> serviceAccountName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'forceSynchronization': ?forceSynchronization,
      'kubernetesSecretType': kubernetesSecretType,
      'location': ?location,
      'objectSecretMapping':
          pulumi.Input.mapInputValue<
            List<KubernetesSecretObjectMapping>,
            List<Map<String, dynamic>>
          >(
            objectSecretMapping,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesSecretObjectMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'secretProviderClassName': secretProviderClassName,
      'secretSyncName': ?secretSyncName,
      'serviceAccountName': serviceAccountName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      forceSynchronization: pulumi.decodeOptionalInput(
        map['forceSynchronization'],
        pulumi.decodeString,
      ),
      kubernetesSecretType: pulumi.decodeInput(
        map['kubernetesSecretType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      objectSecretMapping: pulumi.decodeInput(
        map['objectSecretMapping'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesSecretObjectMapping.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretProviderClassName: pulumi.decodeInput(
        map['secretProviderClassName'],
        pulumi.decodeString,
      ),
      secretSyncName: pulumi.decodeOptionalInput(
        map['secretSyncName'],
        pulumi.decodeString,
      ),
      serviceAccountName: pulumi.decodeInput(
        map['serviceAccountName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
