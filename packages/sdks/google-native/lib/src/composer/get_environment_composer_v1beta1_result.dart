// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_response_composer_v1beta1.dart';
import 'storage_config_response_composer_v1beta1.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentComposerV1beta1Result({
  /// Configuration parameters for this environment.
  final EnvironmentConfigResponseComposerV1beta1? config,

  /// The time at which this environment was created.
  final String? createTime,

  /// Optional. User-defined labels for this environment. The labels map can contain no more than 64 entries. Entries of the labels map are UTF8 strings that comply with the following restrictions: * Keys must conform to regexp: \p{Ll}\p{Lo}{0,62} * Values must conform to regexp: [\p{Ll}\p{Lo}\p{N}_-]{0,63} * Both keys and values are additionally constrained to be &lt;= 128 bytes in size.
  final Map<String, String>? labels,

  /// The resource name of the environment, in the form: "projects/{projectId}/locations/{locationId}/environments/{environmentId}" EnvironmentId must start with a lowercase letter followed by up to 63 lowercase letters, numbers, or hyphens, and cannot end with a hyphen.
  final String? name,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// The current state of the environment.
  final String? state,

  /// Optional. Storage configuration for this environment.
  final StorageConfigResponseComposerV1beta1? storageConfig,

  /// The time at which this environment was last modified.
  final String? updateTime,

  /// The UUID (Universally Unique IDentifier) associated with this environment. This value is generated when the environment is created.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'labels': ?labels,
      'name': ?name,
      'satisfiesPzs': ?satisfiesPzs,
      'state': ?state,
      'storageConfig': ?storageConfig?.toMap(),
      'updateTime': ?updateTime,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeNullableObject(
        map['config'],
        EnvironmentConfigResponseComposerV1beta1.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageConfig: pulumi.decodeNullableObject(
        map['storageConfig'],
        StorageConfigResponseComposerV1beta1.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
