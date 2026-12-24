// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute_properties.dart';
import 'container.dart';
import 'container_group_diagnostics.dart';
import 'container_group_identity.dart';
import 'container_group_profile_reference_definition.dart';
import 'container_group_subnet_id.dart';
import 'deployment_extension_spec.dart';
import 'dns_configuration.dart';
import 'encryption_properties.dart';
import 'image_registry_credential.dart';
import 'init_container_definition.dart';
import 'ip_address.dart';
import 'standby_pool_profile_definition.dart';
import 'volume.dart';

/// {@template pulumi_containerinstance_container_group_args_doc}
/// The set of arguments for ContainerGroup.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_container_group_args_doc}
class const ContainerGroupArgs({
  /// The properties for confidential container group
  final pulumi.Input<ConfidentialComputeProperties?>?
  confidentialComputeProperties,

  /// The name of the container group.
  final pulumi.Input<String?>? containerGroupName,

  /// The reference container group profile properties.
  final pulumi.Input<ContainerGroupProfileReferenceDefinition?>?
  containerGroupProfile,

  /// The containers within the container group.
  required final pulumi.Input<List<Container>> containers,

  /// The diagnostic information for a container group.
  final pulumi.Input<ContainerGroupDiagnostics?>? diagnostics,

  /// The DNS config information for a container group.
  final pulumi.Input<DnsConfiguration?>? dnsConfig,

  /// The encryption properties for a container group.
  final pulumi.Input<EncryptionProperties?>? encryptionProperties,

  /// extensions used by virtual kubelet
  final pulumi.Input<List<DeploymentExtensionSpec>?>? extensions,

  /// The identity of the container group, if configured.
  final pulumi.Input<ContainerGroupIdentity?>? identity,

  /// The image registry credentials by which the container group is created from.
  final pulumi.Input<List<ImageRegistryCredential>?>? imageRegistryCredentials,

  /// The init containers for a container group.
  final pulumi.Input<List<InitContainerDefinition>?>? initContainers,

  /// The IP address type of the container group.
  final pulumi.Input<IpAddress?>? ipAddress,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The operating system type required by the containers in the container group.
  final pulumi.Input<dynamic>? osType,

  /// The priority of the container group.
  final pulumi.Input<dynamic>? priority,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Restart policy for all containers within the container group.
  /// - `Always` Always restart
  /// - `OnFailure` Restart on failure
  /// - `Never` Never restart
  final pulumi.Input<dynamic>? restartPolicy,

  /// The SKU for a container group.
  final pulumi.Input<dynamic>? sku,

  /// The reference standby pool profile properties.
  final pulumi.Input<StandbyPoolProfileDefinition?>? standbyPoolProfile,

  /// The subnet resource IDs for a container group.
  final pulumi.Input<List<ContainerGroupSubnetId>?>? subnetIds,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The list of volumes that can be mounted by containers in this container group.
  final pulumi.Input<List<Volume>?>? volumes,

  /// The zones for the container group.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialComputeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialComputeProperties,
            Map<String, dynamic>
          >(confidentialComputeProperties, (value) => value.toMap()),
      'containerGroupName': ?containerGroupName,
      'containerGroupProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerGroupProfileReferenceDefinition,
            Map<String, dynamic>
          >(containerGroupProfile, (value) => value.toMap()),
      'containers':
          pulumi
              .Input.mapInputValue<List<Container>, List<Map<String, dynamic>>>(
            containers,
            (value) => pulumi.Input.encodeList<Container, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerGroupDiagnostics,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'dnsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DnsConfiguration,
            Map<String, dynamic>
          >(dnsConfig, (value) => value.toMap()),
      'encryptionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionProperties,
            Map<String, dynamic>
          >(encryptionProperties, (value) => value.toMap()),
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentExtensionSpec>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentExtensionSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerGroupIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'imageRegistryCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageRegistryCredential>,
            List<Map<String, dynamic>>
          >(
            imageRegistryCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  ImageRegistryCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<InitContainerDefinition>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  InitContainerDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress':
          ?pulumi.Input.mapOptionalInputValue<IpAddress, Map<String, dynamic>>(
            ipAddress,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'osType': ?osType,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'restartPolicy': ?restartPolicy,
      'sku': ?sku,
      'standbyPoolProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StandbyPoolProfileDefinition,
            Map<String, dynamic>
          >(standbyPoolProfile, (value) => value.toMap()),
      'subnetIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerGroupSubnetId>,
            List<Map<String, dynamic>>
          >(
            subnetIds,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerGroupSubnetId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Volume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) => pulumi.Input.encodeList<Volume, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialComputeProperties: pulumi.decodeOptionalObjectInput(
        map['confidentialComputeProperties'],
        ConfidentialComputeProperties.fromMap,
      ),
      containerGroupName: pulumi.decodeOptionalInput(
        map['containerGroupName'],
        pulumi.decodeString,
      ),
      containerGroupProfile: pulumi.decodeOptionalObjectInput(
        map['containerGroupProfile'],
        ContainerGroupProfileReferenceDefinition.fromMap,
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, Container.fromMap),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        ContainerGroupDiagnostics.fromMap,
      ),
      dnsConfig: pulumi.decodeOptionalObjectInput(
        map['dnsConfig'],
        DnsConfiguration.fromMap,
      ),
      encryptionProperties: pulumi.decodeOptionalObjectInput(
        map['encryptionProperties'],
        EncryptionProperties.fromMap,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentExtensionSpec.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ContainerGroupIdentity.fromMap,
      ),
      imageRegistryCredentials: pulumi.decodeOptionalInput(
        map['imageRegistryCredentials'],
        (value) =>
            pulumi.decodeObjectList(value, ImageRegistryCredential.fromMap),
      ),
      initContainers: pulumi.decodeOptionalInput(
        map['initContainers'],
        (value) =>
            pulumi.decodeObjectList(value, InitContainerDefinition.fromMap),
      ),
      ipAddress: pulumi.decodeOptionalObjectInput(
        map['ipAddress'],
        IpAddress.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], (value) => value),
      priority: pulumi.decodeOptionalInput(map['priority'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restartPolicy: pulumi.decodeOptionalInput(
        map['restartPolicy'],
        (value) => value,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], (value) => value),
      standbyPoolProfile: pulumi.decodeOptionalObjectInput(
        map['standbyPoolProfile'],
        StandbyPoolProfileDefinition.fromMap,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerGroupSubnetId.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, Volume.fromMap),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
