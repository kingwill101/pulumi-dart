// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'kubernetes_secret_object_mapping_response.dart';
import 'secret_sync_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSecretSync.
class const GetSecretSyncResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The complex type of the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// ForceSynchronization can be used to force the secret synchronization. The secret synchronization is triggered by changing the value in this field. This field is not used to resolve synchronization conflicts.
  final String? forceSynchronization,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Type specifies the type of the Kubernetes secret object, e.g. "Opaque" or"kubernetes.io/tls". The controller must have permission to create secrets of the specified type.
  final String? kubernetesSecretType,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// An array of SecretObjectData that maps secret data from the external secret provider to the Kubernetes secret. Each entry specifies the source secret in the external provider and the corresponding key in the Kubernetes secret.
  final List<KubernetesSecretObjectMappingResponse>? objectSecretMapping,

  /// Provisioning state of the SecretSync instance.
  final String? provisioningState,

  /// SecretProviderClassName specifies the name of the SecretProviderClass resource, which contains the information needed to access the cloud provider secret store.
  final String? secretProviderClassName,

  /// ServiceAccountName specifies the name of the service account used to access the cloud provider secret store. The audience field in the service account token must be passed as parameter in the controller configuration. The audience is used when requesting a token from the API server for the service account; the supported audiences are defined by each provider.
  final String? serviceAccountName,

  /// SecretSyncStatus defines the observed state of the secret synchronization process.
  final SecretSyncStatusResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'extendedLocation': ?extendedLocation?.toMap(),
      'forceSynchronization': ?forceSynchronization,
      'id': ?id,
      'kubernetesSecretType': ?kubernetesSecretType,
      'location': ?location,
      'name': ?name,
      'objectSecretMapping': ?switch (objectSecretMapping) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KubernetesSecretObjectMappingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'secretProviderClassName': ?secretProviderClassName,
      'serviceAccountName': ?serviceAccountName,
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      forceSynchronization: pulumi.decodeOptional(
        map['forceSynchronization'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesSecretType: pulumi.decodeOptional(
        map['kubernetesSecretType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectSecretMapping: pulumi.decodeOptional(
        map['objectSecretMapping'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesSecretObjectMappingResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      secretProviderClassName: pulumi.decodeOptional(
        map['secretProviderClassName'],
        pulumi.decodeString,
      ),
      serviceAccountName: pulumi.decodeOptional(
        map['serviceAccountName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        SecretSyncStatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
