// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_scoped_volume.dart';
import 'container_label.dart';
import 'diagnostics_ref.dart';
import 'endpoint_properties.dart';
import 'environment_variable.dart';
import 'image_registry_credential.dart';
import 'reliable_collections_ref.dart';
import 'resource_requirements.dart';
import 'setting.dart';
import 'volume_reference.dart';

/// Describes a container and its runtime properties.
class const ContainerCodePackageProperties({
  /// Command array to execute within the container in exec form.
  final pulumi.Input<List<String>?>? commands,

  /// Reference to sinks in DiagnosticsDescription.
  final pulumi.Input<DiagnosticsRef?>? diagnostics,

  /// The endpoints exposed by this container.
  final pulumi.Input<List<EndpointProperties>?>? endpoints,

  /// Override for the default entry point in the container.
  final pulumi.Input<String?>? entrypoint,

  /// The environment variables to set in this container
  final pulumi.Input<List<EnvironmentVariable>?>? environmentVariables,

  /// The Container image to use.
  required final pulumi.Input<String> image,

  /// Image registry credential.
  final pulumi.Input<ImageRegistryCredential?>? imageRegistryCredential,

  /// The labels to set in this container.
  final pulumi.Input<List<ContainerLabel>?>? labels,

  /// The name of the code package.
  required final pulumi.Input<String> name,

  /// A list of ReliableCollection resources used by this particular code package. Please refer to ReliableCollectionsRef for more details.
  final pulumi.Input<List<ReliableCollectionsRef>?>? reliableCollectionsRefs,

  /// The resources required by this container.
  required final pulumi.Input<ResourceRequirements> resources,

  /// The settings to set in this container. The setting file path can be fetched from environment variable "Fabric_SettingPath". The path for Windows container is "C:\\secrets". The path for Linux container is "/var/secrets".
  final pulumi.Input<List<Setting>?>? settings,

  /// Volumes to be attached to the container. The lifetime of these volumes is independent of the application's lifetime.
  final pulumi.Input<List<VolumeReference>?>? volumeRefs,

  /// Volumes to be attached to the container. The lifetime of these volumes is scoped to the application's lifetime.
  final pulumi.Input<List<ApplicationScopedVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsRef,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointProperties>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entrypoint': ?entrypoint,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'imageRegistryCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRegistryCredential,
            Map<String, dynamic>
          >(imageRegistryCredential, (value) => value.toMap()),
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<ContainerLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
      'reliableCollectionsRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReliableCollectionsRef>,
            List<Map<String, dynamic>>
          >(
            reliableCollectionsRefs,
            (value) =>
                pulumi.Input.encodeList<
                  ReliableCollectionsRef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<Setting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) => pulumi.Input.encodeList<Setting, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'volumeRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeReference>,
            List<Map<String, dynamic>>
          >(
            volumeRefs,
            (value) =>
                pulumi.Input.encodeList<VolumeReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationScopedVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationScopedVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        DiagnosticsRef.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, EndpointProperties.fromMap),
      ),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imageRegistryCredential: pulumi.decodeOptionalObjectInput(
        map['imageRegistryCredential'],
        ImageRegistryCredential.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, ContainerLabel.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      reliableCollectionsRefs: pulumi.decodeOptionalInput(
        map['reliableCollectionsRefs'],
        (value) =>
            pulumi.decodeObjectList(value, ReliableCollectionsRef.fromMap),
      ),
      resources: pulumi.decodeObjectInput(
        map['resources'],
        ResourceRequirements.fromMap,
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, Setting.fromMap),
      ),
      volumeRefs: pulumi.decodeOptionalInput(
        map['volumeRefs'],
        (value) => pulumi.decodeObjectList(value, VolumeReference.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationScopedVolume.fromMap),
      ),
    );
  }
}
