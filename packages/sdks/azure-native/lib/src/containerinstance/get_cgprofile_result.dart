// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute_properties_response.dart';
import 'container_group_diagnostics_response.dart';
import 'container_response.dart';
import 'deployment_extension_spec_response.dart';
import 'encryption_properties_response.dart';
import 'image_registry_credential_response.dart';
import 'init_container_definition_response.dart';
import 'ip_address_response.dart';
import 'security_context_definition_response.dart';
import 'system_data_response.dart';
import 'volume_response.dart';

/// Result data returned by getCGProfile.
class const GetCGProfileResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The properties for confidential container group
  final ConfidentialComputePropertiesResponse? confidentialComputeProperties,

  /// The containers within the container group.
  final List<ContainerResponse>? containers,

  /// The diagnostic information for a container group.
  final ContainerGroupDiagnosticsResponse? diagnostics,

  /// The encryption properties for a container group.
  final EncryptionPropertiesResponse? encryptionProperties,

  /// extensions used by virtual kubelet
  final List<DeploymentExtensionSpecResponse>? extensions,

  /// The resource id.
  final String? id,

  /// The image registry credentials by which the container group is created from.
  final List<ImageRegistryCredentialResponse>? imageRegistryCredentials,

  /// The init containers for a container group.
  final List<InitContainerDefinitionResponse>? initContainers,

  /// The IP address type of the container group.
  final IpAddressResponse? ipAddress,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The operating system type required by the containers in the container group.
  final String? osType,

  /// The priority of the container group.
  final String? priority,

  /// Registered revisions are calculated at request time based off the records in the table logs.
  final List<int>? registeredRevisions,

  /// Restart policy for all containers within the container group.
  /// - `Always` Always restart
  /// - `OnFailure` Restart on failure
  /// - `Never` Never restart
  final String? restartPolicy,

  /// Container group profile current revision number
  final int? revision,

  /// The container security properties.
  final SecurityContextDefinitionResponse? securityContext,

  /// Shutdown grace period for containers in a container group.
  final String? shutdownGracePeriod,

  /// The SKU for a container group.
  final String? sku,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Post completion time to live for containers of a CG
  final String? timeToLive,

  /// The resource type.
  final String? type,

  /// Gets or sets Krypton use property.
  final bool? useKrypton,

  /// The list of volumes that can be mounted by containers in this container group.
  final List<VolumeResponse>? volumes,

  /// The zones for the container group.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'confidentialComputeProperties': ?confidentialComputeProperties?.toMap(),
      'containers': ?switch (containers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ContainerResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'diagnostics': ?diagnostics?.toMap(),
      'encryptionProperties': ?encryptionProperties?.toMap(),
      'extensions': ?switch (extensions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DeploymentExtensionSpecResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'imageRegistryCredentials': ?switch (imageRegistryCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ImageRegistryCredentialResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'initContainers': ?switch (initContainers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InitContainerDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipAddress': ?ipAddress?.toMap(),
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'priority': ?priority,
      'registeredRevisions': ?registeredRevisions,
      'restartPolicy': ?restartPolicy,
      'revision': ?revision,
      'securityContext': ?securityContext?.toMap(),
      'shutdownGracePeriod': ?shutdownGracePeriod,
      'sku': ?sku,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeToLive': ?timeToLive,
      'type': ?type,
      'useKrypton': ?useKrypton,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VolumeResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      confidentialComputeProperties: pulumi.decodeNullableObject(
        map['confidentialComputeProperties'],
        ConfidentialComputePropertiesResponse.fromMap,
      ),
      containers: pulumi.decodeOptional(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, ContainerResponse.fromMap),
      ),
      diagnostics: pulumi.decodeNullableObject(
        map['diagnostics'],
        ContainerGroupDiagnosticsResponse.fromMap,
      ),
      encryptionProperties: pulumi.decodeNullableObject(
        map['encryptionProperties'],
        EncryptionPropertiesResponse.fromMap,
      ),
      extensions: pulumi.decodeOptional(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentExtensionSpecResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageRegistryCredentials: pulumi.decodeOptional(
        map['imageRegistryCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageRegistryCredentialResponse.fromMap,
        ),
      ),
      initContainers: pulumi.decodeOptional(
        map['initContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          InitContainerDefinitionResponse.fromMap,
        ),
      ),
      ipAddress: pulumi.decodeNullableObject(
        map['ipAddress'],
        IpAddressResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      registeredRevisions: pulumi.decodeOptional(
        map['registeredRevisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      restartPolicy: pulumi.decodeOptional(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeInt),
      securityContext: pulumi.decodeNullableObject(
        map['securityContext'],
        SecurityContextDefinitionResponse.fromMap,
      ),
      shutdownGracePeriod: pulumi.decodeOptional(
        map['shutdownGracePeriod'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeToLive: pulumi.decodeOptional(map['timeToLive'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useKrypton: pulumi.decodeOptional(map['useKrypton'], pulumi.decodeBool),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
