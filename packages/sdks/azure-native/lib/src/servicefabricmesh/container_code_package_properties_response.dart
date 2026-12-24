// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_scoped_volume_response.dart';
import 'container_instance_view_response.dart';
import 'container_label_response.dart';
import 'diagnostics_ref_response.dart';
import 'endpoint_properties_response.dart';
import 'environment_variable_response.dart';
import 'image_registry_credential_response.dart';
import 'reliable_collections_ref_response.dart';
import 'resource_requirements_response.dart';
import 'setting_response.dart';
import 'volume_reference_response.dart';

/// Describes a container and its runtime properties.
class const ContainerCodePackagePropertiesResponse({
  /// Command array to execute within the container in exec form.
  final pulumi.Input<List<String>?>? commands,

  /// Reference to sinks in DiagnosticsDescription.
  final pulumi.Input<DiagnosticsRefResponse?>? diagnostics,

  /// The endpoints exposed by this container.
  final pulumi.Input<List<EndpointPropertiesResponse>?>? endpoints,

  /// Override for the default entry point in the container.
  final pulumi.Input<String?>? entrypoint,

  /// The environment variables to set in this container
  final pulumi.Input<List<EnvironmentVariableResponse>?>? environmentVariables,

  /// The Container image to use.
  required final pulumi.Input<String> image,

  /// Image registry credential.
  final pulumi.Input<ImageRegistryCredentialResponse?>? imageRegistryCredential,

  /// Runtime information of a container instance.
  required final pulumi.Input<ContainerInstanceViewResponse> instanceView,

  /// The labels to set in this container.
  final pulumi.Input<List<ContainerLabelResponse>?>? labels,

  /// The name of the code package.
  required final pulumi.Input<String> name,

  /// A list of ReliableCollection resources used by this particular code package. Please refer to ReliableCollectionsRef for more details.
  final pulumi.Input<List<ReliableCollectionsRefResponse>?>?
  reliableCollectionsRefs,

  /// The resources required by this container.
  required final pulumi.Input<ResourceRequirementsResponse> resources,

  /// The settings to set in this container. The setting file path can be fetched from environment variable "Fabric_SettingPath". The path for Windows container is "C:\\secrets". The path for Linux container is "/var/secrets".
  final pulumi.Input<List<SettingResponse>?>? settings,

  /// Volumes to be attached to the container. The lifetime of these volumes is independent of the application's lifetime.
  final pulumi.Input<List<VolumeReferenceResponse>?>? volumeRefs,

  /// Volumes to be attached to the container. The lifetime of these volumes is scoped to the application's lifetime.
  final pulumi.Input<List<ApplicationScopedVolumeResponse>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsRefResponse,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entrypoint': ?entrypoint,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariableResponse>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'imageRegistryCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRegistryCredentialResponse,
            Map<String, dynamic>
          >(imageRegistryCredential, (value) => value.toMap()),
      'instanceView':
          pulumi.Input.mapInputValue<
            ContainerInstanceViewResponse,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerLabelResponse>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerLabelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'reliableCollectionsRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReliableCollectionsRefResponse>,
            List<Map<String, dynamic>>
          >(
            reliableCollectionsRefs,
            (value) =>
                pulumi.Input.encodeList<
                  ReliableCollectionsRefResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            ResourceRequirementsResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SettingResponse>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<SettingResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'volumeRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            volumeRefs,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationScopedVolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationScopedVolumeResponse,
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
        DiagnosticsRefResponse.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointPropertiesResponse.fromMap),
      ),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVariableResponse.fromMap),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imageRegistryCredential: pulumi.decodeOptionalObjectInput(
        map['imageRegistryCredential'],
        ImageRegistryCredentialResponse.fromMap,
      ),
      instanceView: pulumi.decodeObjectInput(
        map['instanceView'],
        ContainerInstanceViewResponse.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerLabelResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      reliableCollectionsRefs: pulumi.decodeOptionalInput(
        map['reliableCollectionsRefs'],
        (value) => pulumi.decodeObjectList(
          value,
          ReliableCollectionsRefResponse.fromMap,
        ),
      ),
      resources: pulumi.decodeObjectInput(
        map['resources'],
        ResourceRequirementsResponse.fromMap,
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, SettingResponse.fromMap),
      ),
      volumeRefs: pulumi.decodeOptionalInput(
        map['volumeRefs'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeReferenceResponse.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationScopedVolumeResponse.fromMap,
        ),
      ),
    );
  }
}
