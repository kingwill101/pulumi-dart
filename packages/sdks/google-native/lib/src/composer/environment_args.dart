// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config.dart';
import 'environment_state.dart';
import 'storage_config.dart';

/// {@template pulumi_composer_v1_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_composer_v1_environment_args_doc}
class const EnvironmentArgs({
  /// Configuration parameters for this environment.
  final pulumi.Input<EnvironmentConfig?>? config,

  /// Optional. User-defined labels for this environment. The labels map can contain no more than 64 entries. Entries of the labels map are UTF8 strings that comply with the following restrictions: * Keys must conform to regexp: \p{Ll}\p{Lo}{0,62} * Values must conform to regexp: [\p{Ll}\p{Lo}\p{N}_-]{0,63} * Both keys and values are additionally constrained to be &lt;= 128 bytes in size.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The resource name of the environment, in the form: "projects/{projectId}/locations/{locationId}/environments/{environmentId}" EnvironmentId must start with a lowercase letter followed by up to 63 lowercase letters, numbers, or hyphens, and cannot end with a hyphen.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The current state of the environment.
  final pulumi.Input<EnvironmentState?>? state,

  /// Optional. Storage configuration for this environment.
  final pulumi.Input<StorageConfig?>? storageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'state': ?pulumi.Input.mapOptionalInputValue<EnvironmentState, String>(
        state,
        (value) => value.wireValue,
      ),
      'storageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StorageConfig,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        EnvironmentConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        EnvironmentState.fromValue,
      ),
      storageConfig: pulumi.decodeOptionalObjectInput(
        map['storageConfig'],
        StorageConfig.fromMap,
      ),
    );
  }
}
