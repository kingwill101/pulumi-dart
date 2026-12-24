// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_version_code_artifact.dart';
import 'get_image_version_cpu_configuration.dart';
import 'get_image_version_hook.dart';
import 'get_image_version_logging.dart';
import 'get_image_version_resource.dart';

/// Result data returned by getImageVersion.
class const GetImageVersionResult({
  /// Additional OS capabilities granted to the MicroVM runtime environment.
  final List<String>? additionalOsCapabilities,

  /// ARN of the base MicroVM image used.
  final String? baseImageArn,

  /// Version of the base MicroVM image used.
  final String? baseImageVersion,

  /// ARN of the IAM role used to build the image version.
  final String? buildRoleArn,

  /// Code artifact for this version. See `codeArtifact` below.
  final List<GetImageVersionCodeArtifact>? codeArtifacts,

  /// List of supported CPU configurations. See `cpuConfiguration` below.
  final List<GetImageVersionCpuConfiguration>? cpuConfigurations,

  /// Timestamp when the version was created.
  final String? createdAt,

  /// Description of the version.
  final String? description,

  /// List of egress network connectors available to the MicroVM at runtime.
  final List<String>? egressNetworkConnectors,

  /// Environment variables set in the MicroVM runtime environment.
  final Map<String, String>? environmentVariables,

  /// Lifecycle hook configuration. See `hooks` below.
  final List<GetImageVersionHook>? hooks,

  /// ARN of the MicroVM image.
  final String? imageArn,
  final String? imageIdentifier,
  final String? imageVersion,

  /// Logging configuration for this version. See `logging` below.
  final List<GetImageVersionLogging>? loggings,
  final String? region,

  /// Resource requirements for the MicroVM. See `resources` below.
  final List<GetImageVersionResource>? resources,

  /// Current state of the version.
  final String? state,

  /// Reason for the current state.
  final String? stateReason,

  /// Availability status of the version. `ACTIVE` versions can launch new MicroVMs; `INACTIVE` versions cannot.
  final String? status,

  /// Map of tags assigned to the version.
  final Map<String, String>? tags,

  /// Timestamp when the version was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalOsCapabilities': ?additionalOsCapabilities,
      'baseImageArn': ?baseImageArn,
      'baseImageVersion': ?baseImageVersion,
      'buildRoleArn': ?buildRoleArn,
      'codeArtifacts': ?switch (codeArtifacts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageVersionCodeArtifact,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cpuConfigurations': ?switch (cpuConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageVersionCpuConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'description': ?description,
      'egressNetworkConnectors': ?egressNetworkConnectors,
      'environmentVariables': ?environmentVariables,
      'hooks': ?switch (hooks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageVersionHook, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'imageArn': ?imageArn,
      'imageIdentifier': ?imageIdentifier,
      'imageVersion': ?imageVersion,
      'loggings': ?switch (loggings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageVersionLogging, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageVersionResource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'stateReason': ?stateReason,
      'status': ?status,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalOsCapabilities: pulumi.decodeOptional(
        map['additionalOsCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseImageArn: pulumi.decodeOptional(
        map['baseImageArn'],
        pulumi.decodeString,
      ),
      baseImageVersion: pulumi.decodeOptional(
        map['baseImageVersion'],
        pulumi.decodeString,
      ),
      buildRoleArn: pulumi.decodeOptional(
        map['buildRoleArn'],
        pulumi.decodeString,
      ),
      codeArtifacts: pulumi.decodeOptional(
        map['codeArtifacts'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageVersionCodeArtifact.fromMap),
      ),
      cpuConfigurations: pulumi.decodeOptional(
        map['cpuConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageVersionCpuConfiguration.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      egressNetworkConnectors: pulumi.decodeOptional(
        map['egressNetworkConnectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environmentVariables: pulumi.decodeOptional(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hooks: pulumi.decodeOptional(
        map['hooks'],
        (value) => pulumi.decodeObjectList(value, GetImageVersionHook.fromMap),
      ),
      imageArn: pulumi.decodeOptional(map['imageArn'], pulumi.decodeString),
      imageIdentifier: pulumi.decodeOptional(
        map['imageIdentifier'],
        pulumi.decodeString,
      ),
      imageVersion: pulumi.decodeOptional(
        map['imageVersion'],
        pulumi.decodeString,
      ),
      loggings: pulumi.decodeOptional(
        map['loggings'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageVersionLogging.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageVersionResource.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
