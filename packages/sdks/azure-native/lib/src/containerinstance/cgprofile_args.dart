// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute_properties.dart';
import 'container.dart';
import 'container_group_diagnostics.dart';
import 'deployment_extension_spec.dart';
import 'encryption_properties.dart';
import 'image_registry_credential.dart';
import 'init_container_definition.dart';
import 'ip_address.dart';
import 'security_context_definition.dart';
import 'volume.dart';

/// {@template pulumi_containerinstance_cgprofile_args_doc}
/// The set of arguments for CGProfile.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_cgprofile_args_doc}
class const CGProfileArgs({
  /// The properties for confidential container group
  final pulumi.Input<ConfidentialComputeProperties?>?
  confidentialComputeProperties,

  /// ContainerGroupProfile name.
  final pulumi.Input<String?>? containerGroupProfileName,

  /// The containers within the container group.
  required final pulumi.Input<List<Container>> containers,

  /// The diagnostic information for a container group.
  final pulumi.Input<ContainerGroupDiagnostics?>? diagnostics,

  /// The encryption properties for a container group.
  final pulumi.Input<EncryptionProperties?>? encryptionProperties,

  /// extensions used by virtual kubelet
  final pulumi.Input<List<DeploymentExtensionSpec>?>? extensions,

  /// The image registry credentials by which the container group is created from.
  final pulumi.Input<List<ImageRegistryCredential>?>? imageRegistryCredentials,

  /// The init containers for a container group.
  final pulumi.Input<List<InitContainerDefinition>?>? initContainers,

  /// The IP address type of the container group.
  final pulumi.Input<IpAddress?>? ipAddress,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The operating system type required by the containers in the container group.
  required final pulumi.Input<dynamic> osType,

  /// The priority of the container group.
  final pulumi.Input<dynamic>? priority,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Restart policy for all containers within the container group.
  /// - `Always` Always restart
  /// - `OnFailure` Restart on failure
  /// - `Never` Never restart
  final pulumi.Input<dynamic>? restartPolicy,

  /// The container security properties.
  final pulumi.Input<SecurityContextDefinition?>? securityContext,

  /// Shutdown grace period for containers in a container group.
  final pulumi.Input<String?>? shutdownGracePeriod,

  /// The SKU for a container group.
  final pulumi.Input<dynamic>? sku,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Post completion time to live for containers of a CG
  final pulumi.Input<String?>? timeToLive,

  /// Gets or sets Krypton use property.
  final pulumi.Input<bool?>? useKrypton,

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
      'containerGroupProfileName': ?containerGroupProfileName,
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
      'osType': osType,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'restartPolicy': ?restartPolicy,
      'securityContext':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityContextDefinition,
            Map<String, dynamic>
          >(securityContext, (value) => value.toMap()),
      'shutdownGracePeriod': ?shutdownGracePeriod,
      'sku': ?sku,
      'tags': ?tags,
      'timeToLive': ?timeToLive,
      'useKrypton': ?useKrypton,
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
      containerGroupProfileName: pulumi.decodeOptionalInput(
        map['containerGroupProfileName'],
        pulumi.decodeString,
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, Container.fromMap),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        ContainerGroupDiagnostics.fromMap,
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
      osType: pulumi.decodeInput(map['osType'], (value) => value),
      priority: pulumi.decodeOptionalInput(map['priority'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restartPolicy: pulumi.decodeOptionalInput(
        map['restartPolicy'],
        (value) => value,
      ),
      securityContext: pulumi.decodeOptionalObjectInput(
        map['securityContext'],
        SecurityContextDefinition.fromMap,
      ),
      shutdownGracePeriod: pulumi.decodeOptionalInput(
        map['shutdownGracePeriod'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeString,
      ),
      useKrypton: pulumi.decodeOptionalInput(
        map['useKrypton'],
        pulumi.decodeBool,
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
