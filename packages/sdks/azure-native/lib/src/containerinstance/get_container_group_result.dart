// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute_properties_response.dart';
import 'container_container_group_response.dart';
import 'container_group_diagnostics_response.dart';
import 'container_group_identity_response.dart';
import 'container_group_profile_reference_definition_response.dart';
import 'container_group_properties_response_instance_view.dart';
import 'container_group_subnet_id_response.dart';
import 'deployment_extension_spec_response.dart';
import 'dns_configuration_response.dart';
import 'encryption_properties_response.dart';
import 'image_registry_credential_container_group_response.dart';
import 'init_container_definition_container_group_response.dart';
import 'ip_address_response.dart';
import 'standby_pool_profile_definition_response.dart';
import 'volume_container_group_response.dart';

/// Result data returned by getContainerGroup.
class const GetContainerGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The properties for confidential container group
  final ConfidentialComputePropertiesResponse? confidentialComputeProperties,

  /// The reference container group profile properties.
  final ContainerGroupProfileReferenceDefinitionResponse? containerGroupProfile,

  /// The containers within the container group.
  final List<ContainerContainerGroupResponse>? containers,

  /// The diagnostic information for a container group.
  final ContainerGroupDiagnosticsResponse? diagnostics,

  /// The DNS config information for a container group.
  final DnsConfigurationResponse? dnsConfig,

  /// The encryption properties for a container group.
  final EncryptionPropertiesResponse? encryptionProperties,

  /// extensions used by virtual kubelet
  final List<DeploymentExtensionSpecResponse>? extensions,

  /// The resource id.
  final String? id,

  /// The identity of the container group, if configured.
  final ContainerGroupIdentityResponse? identity,

  /// The image registry credentials by which the container group is created from.
  final List<ImageRegistryCredentialContainerGroupResponse>?
  imageRegistryCredentials,

  /// The init containers for a container group.
  final List<InitContainerDefinitionContainerGroupResponse>? initContainers,

  /// The instance view of the container group. Only valid in response.
  final ContainerGroupPropertiesResponseInstanceView? instanceView,

  /// The IP address type of the container group.
  final IpAddressResponse? ipAddress,

  /// The flag indicating whether the container group is created by standby pool.
  final bool? isCreatedFromStandbyPool,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The operating system type required by the containers in the container group.
  final String? osType,

  /// The priority of the container group.
  final String? priority,

  /// The provisioning state of the container group. This only appears in the response.
  final String? provisioningState,

  /// Restart policy for all containers within the container group.
  /// - `Always` Always restart
  /// - `OnFailure` Restart on failure
  /// - `Never` Never restart
  final String? restartPolicy,

  /// The SKU for a container group.
  final String? sku,

  /// The reference standby pool profile properties.
  final StandbyPoolProfileDefinitionResponse? standbyPoolProfile,

  /// The subnet resource IDs for a container group.
  final List<ContainerGroupSubnetIdResponse>? subnetIds,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,

  /// The list of volumes that can be mounted by containers in this container group.
  final List<VolumeContainerGroupResponse>? volumes,

  /// The zones for the container group.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'confidentialComputeProperties': ?confidentialComputeProperties?.toMap(),
      'containerGroupProfile': ?containerGroupProfile?.toMap(),
      'containers': ?switch (containers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContainerContainerGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'diagnostics': ?diagnostics?.toMap(),
      'dnsConfig': ?dnsConfig?.toMap(),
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
      'identity': ?identity?.toMap(),
      'imageRegistryCredentials': ?switch (imageRegistryCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ImageRegistryCredentialContainerGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'initContainers': ?switch (initContainers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InitContainerDefinitionContainerGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceView': ?instanceView?.toMap(),
      'ipAddress': ?ipAddress?.toMap(),
      'isCreatedFromStandbyPool': ?isCreatedFromStandbyPool,
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'priority': ?priority,
      'provisioningState': ?provisioningState,
      'restartPolicy': ?restartPolicy,
      'sku': ?sku,
      'standbyPoolProfile': ?standbyPoolProfile?.toMap(),
      'subnetIds': ?switch (subnetIds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContainerGroupSubnetIdResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'type': ?type,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VolumeContainerGroupResponse,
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
      containerGroupProfile: pulumi.decodeNullableObject(
        map['containerGroupProfile'],
        ContainerGroupProfileReferenceDefinitionResponse.fromMap,
      ),
      containers: pulumi.decodeOptional(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerContainerGroupResponse.fromMap,
        ),
      ),
      diagnostics: pulumi.decodeNullableObject(
        map['diagnostics'],
        ContainerGroupDiagnosticsResponse.fromMap,
      ),
      dnsConfig: pulumi.decodeNullableObject(
        map['dnsConfig'],
        DnsConfigurationResponse.fromMap,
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ContainerGroupIdentityResponse.fromMap,
      ),
      imageRegistryCredentials: pulumi.decodeOptional(
        map['imageRegistryCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageRegistryCredentialContainerGroupResponse.fromMap,
        ),
      ),
      initContainers: pulumi.decodeOptional(
        map['initContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          InitContainerDefinitionContainerGroupResponse.fromMap,
        ),
      ),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        ContainerGroupPropertiesResponseInstanceView.fromMap,
      ),
      ipAddress: pulumi.decodeNullableObject(
        map['ipAddress'],
        IpAddressResponse.fromMap,
      ),
      isCreatedFromStandbyPool: pulumi.decodeOptional(
        map['isCreatedFromStandbyPool'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      restartPolicy: pulumi.decodeOptional(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      standbyPoolProfile: pulumi.decodeNullableObject(
        map['standbyPoolProfile'],
        StandbyPoolProfileDefinitionResponse.fromMap,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerGroupSubnetIdResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeContainerGroupResponse.fromMap,
        ),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
