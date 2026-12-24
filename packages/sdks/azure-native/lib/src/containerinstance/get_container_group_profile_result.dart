// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute_properties_response.dart';
import 'container_container_group_profile_response.dart';
import 'container_group_diagnostics_response.dart';
import 'deployment_extension_spec_response.dart';
import 'encryption_properties_response.dart';
import 'image_registry_credential_container_group_profile_response.dart';
import 'init_container_definition_container_group_profile_response.dart';
import 'ip_address_response.dart';
import 'volume_container_group_profile_response.dart';

/// Result data returned by getContainerGroupProfile.
class const GetContainerGroupProfileResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The properties for confidential container group
  final ConfidentialComputePropertiesResponse? confidentialComputeProperties,

  /// The containers within the container group.
  final List<ContainerContainerGroupProfileResponse>? containers,

  /// The diagnostic information for a container group.
  final ContainerGroupDiagnosticsResponse? diagnostics,

  /// The encryption properties for a container group.
  final EncryptionPropertiesResponse? encryptionProperties,

  /// extensions used by virtual kubelet
  final List<DeploymentExtensionSpecResponse>? extensions,

  /// The resource id.
  final String? id,

  /// The image registry credentials by which the container group is created from.
  final List<ImageRegistryCredentialContainerGroupProfileResponse>?
  imageRegistryCredentials,

  /// The init containers for a container group.
  final List<InitContainerDefinitionContainerGroupProfileResponse>?
  initContainers,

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

  /// Restart policy for all containers within the container group.
  /// - `Always` Always restart
  /// - `OnFailure` Restart on failure
  /// - `Never` Never restart
  final String? restartPolicy,

  /// The container group profile current revision number. This only appears in the response.
  final int? revision,

  /// The SKU for a container group.
  final String? sku,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,

  /// The list of volumes that can be mounted by containers in this container group.
  final List<VolumeContainerGroupProfileResponse>? volumes,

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
          pulumi.Input.encodeList<
            ContainerContainerGroupProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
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
            ImageRegistryCredentialContainerGroupProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'initContainers': ?switch (initContainers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InitContainerDefinitionContainerGroupProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipAddress': ?ipAddress?.toMap(),
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'priority': ?priority,
      'restartPolicy': ?restartPolicy,
      'revision': ?revision,
      'sku': ?sku,
      'tags': ?tags,
      'type': ?type,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VolumeContainerGroupProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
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
        (value) => pulumi.decodeObjectList(
          value,
          ContainerContainerGroupProfileResponse.fromMap,
        ),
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
          ImageRegistryCredentialContainerGroupProfileResponse.fromMap,
        ),
      ),
      initContainers: pulumi.decodeOptional(
        map['initContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          InitContainerDefinitionContainerGroupProfileResponse.fromMap,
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
      restartPolicy: pulumi.decodeOptional(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeInt),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeContainerGroupProfileResponse.fromMap,
        ),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
