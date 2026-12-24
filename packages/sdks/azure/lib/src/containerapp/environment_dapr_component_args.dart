// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_dapr_component_metadata.dart';
import 'environment_dapr_component_secret.dart';

/// {@template pulumi_containerapp_environment_dapr_component_environment_dapr_component_args_doc}
/// The set of arguments for EnvironmentDaprComponent.
/// {@endtemplate}
/// {@macro pulumi_containerapp_environment_dapr_component_environment_dapr_component_args_doc}
class const EnvironmentDaprComponentArgs({
  /// The Dapr Component Type. For example `state.azure.blobstorage`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> componentType,

  /// The ID of the Container App Managed Environment for this Dapr Component. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// Should the Dapr sidecar to continue initialisation if the component fails to load. Defaults to `false`
  final pulumi.Input<bool?>? ignoreErrors,

  /// The timeout for component initialisation as a `ISO8601` formatted string. e.g. `5s`, `2h`, `1m`. Defaults to `5s`.
  final pulumi.Input<String?>? initTimeout,

  /// One or more `metadata` blocks as detailed below.
  final pulumi.Input<List<EnvironmentDaprComponentMetadata>?>? metadatas,

  /// The name for this Dapr component. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of scopes to which this component applies.
  ///
  /// &gt; **Note:** See the official docs for more information at https://learn.microsoft.com/en-us/azure/container-apps/dapr-overview?tabs=bicep1%2Cyaml#component-scopes
  final pulumi.Input<List<String>?>? scopes,

  /// A `secret` block as detailed below.
  final pulumi.Input<List<EnvironmentDaprComponentSecret>?>? secrets,

  /// The version of the component.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentType': componentType,
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'ignoreErrors': ?ignoreErrors,
      'initTimeout': ?initTimeout,
      'metadatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentDaprComponentMetadata>,
            List<Map<String, dynamic>>
          >(
            metadatas,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentDaprComponentMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'scopes': ?scopes,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentDaprComponentSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentDaprComponentSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentType: pulumi.decodeInput(
        map['componentType'],
        pulumi.decodeString,
      ),
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      ignoreErrors: pulumi.decodeOptionalInput(
        map['ignoreErrors'],
        pulumi.decodeBool,
      ),
      initTimeout: pulumi.decodeOptionalInput(
        map['initTimeout'],
        pulumi.decodeString,
      ),
      metadatas: pulumi.decodeOptionalInput(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentDaprComponentMetadata.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentDaprComponentSecret.fromMap,
        ),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
