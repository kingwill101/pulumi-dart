// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config.dart';
import 'get_environment_storage_config.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// Configuration parameters for the environment.
  final List<GetEnvironmentConfig>? configs,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? region,
  final List<GetEnvironmentStorageConfig>? storageConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs': ?switch (configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEnvironmentConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'storageConfigs': ?switch (storageConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEnvironmentStorageConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeOptional(
        map['configs'],
        (value) => pulumi.decodeObjectList(value, GetEnvironmentConfig.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      storageConfigs: pulumi.decodeOptional(
        map['storageConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetEnvironmentStorageConfig.fromMap),
      ),
    );
  }
}
