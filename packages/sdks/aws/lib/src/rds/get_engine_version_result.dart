// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_engine_version_filter.dart';

/// Result data returned by getEngineVersion.
class const GetEngineVersionResult({
  /// Default character set for new instances of the engine version.
  final String? defaultCharacterSet,
  final bool? defaultOnly,
  final String? engine,

  /// Description of the engine.
  final String? engineDescription,

  /// Set of log types that the engine version has available for export to CloudWatch Logs.
  final List<String>? exportableLogTypes,
  final List<GetEngineVersionFilter>? filters,
  final bool? hasMajorTarget,
  final bool? hasMinorTarget,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeAll,
  final bool? latest,
  final String? parameterGroupFamily,
  final List<String>? preferredMajorTargets,
  final List<String>? preferredUpgradeTargets,
  final List<String>? preferredVersions,
  final String? region,

  /// Status of the engine version, either `available` or `deprecated`.
  final String? status,

  /// Set of character sets supported by th engine version.
  final List<String>? supportedCharacterSets,

  /// Set of features supported by the engine version.
  final List<String>? supportedFeatureNames,

  /// Set of supported engine version modes.
  final List<String>? supportedModes,

  /// Set of the time zones supported by the engine version.
  final List<String>? supportedTimezones,

  /// Whether the certificates can be rotated without restarting the Aurora instance.
  final bool? supportsCertificateRotationWithoutRestart,

  /// Whether you can use Aurora global databases with the engine version.
  final bool? supportsGlobalDatabases,

  /// Whether the engine version supports integrations with other AWS services.
  final bool? supportsIntegrations,

  /// Whether the engine version supports Aurora Limitless Database.
  final bool? supportsLimitlessDatabase,

  /// Whether the engine version supports local write forwarding or not.
  final bool? supportsLocalWriteForwarding,

  /// Whether the engine version supports exporting the log types specified by `exportableLogTypes` to CloudWatch Logs.
  final bool? supportsLogExportsToCloudwatch,

  /// Whether you can use Aurora parallel query with the engine version.
  final bool? supportsParallelQuery,

  /// Whether the engine version supports read replicas.
  final bool? supportsReadReplica,

  /// Set of versions that are valid major version upgrades for the engine version.
  final List<String>? validMajorTargets,

  /// Set of versions that are valid minor version upgrades for the engine version.
  final List<String>? validMinorTargets,

  /// Set of versions that are valid major or minor upgrades for the engine version.
  final List<String>? validUpgradeTargets,
  final String? version,

  /// Complete engine version.
  final String? versionActual,

  /// Description of the engine version.
  final String? versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultCharacterSet': ?defaultCharacterSet,
      'defaultOnly': ?defaultOnly,
      'engine': ?engine,
      'engineDescription': ?engineDescription,
      'exportableLogTypes': ?exportableLogTypes,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEngineVersionFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hasMajorTarget': ?hasMajorTarget,
      'hasMinorTarget': ?hasMinorTarget,
      'id': ?id,
      'includeAll': ?includeAll,
      'latest': ?latest,
      'parameterGroupFamily': ?parameterGroupFamily,
      'preferredMajorTargets': ?preferredMajorTargets,
      'preferredUpgradeTargets': ?preferredUpgradeTargets,
      'preferredVersions': ?preferredVersions,
      'region': ?region,
      'status': ?status,
      'supportedCharacterSets': ?supportedCharacterSets,
      'supportedFeatureNames': ?supportedFeatureNames,
      'supportedModes': ?supportedModes,
      'supportedTimezones': ?supportedTimezones,
      'supportsCertificateRotationWithoutRestart':
          ?supportsCertificateRotationWithoutRestart,
      'supportsGlobalDatabases': ?supportsGlobalDatabases,
      'supportsIntegrations': ?supportsIntegrations,
      'supportsLimitlessDatabase': ?supportsLimitlessDatabase,
      'supportsLocalWriteForwarding': ?supportsLocalWriteForwarding,
      'supportsLogExportsToCloudwatch': ?supportsLogExportsToCloudwatch,
      'supportsParallelQuery': ?supportsParallelQuery,
      'supportsReadReplica': ?supportsReadReplica,
      'validMajorTargets': ?validMajorTargets,
      'validMinorTargets': ?validMinorTargets,
      'validUpgradeTargets': ?validUpgradeTargets,
      'version': ?version,
      'versionActual': ?versionActual,
      'versionDescription': ?versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultCharacterSet: pulumi.decodeOptional(
        map['defaultCharacterSet'],
        pulumi.decodeString,
      ),
      defaultOnly: pulumi.decodeOptional(map['defaultOnly'], pulumi.decodeBool),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineDescription: pulumi.decodeOptional(
        map['engineDescription'],
        pulumi.decodeString,
      ),
      exportableLogTypes: pulumi.decodeOptional(
        map['exportableLogTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetEngineVersionFilter.fromMap),
      ),
      hasMajorTarget: pulumi.decodeOptional(
        map['hasMajorTarget'],
        pulumi.decodeBool,
      ),
      hasMinorTarget: pulumi.decodeOptional(
        map['hasMinorTarget'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeAll: pulumi.decodeOptional(map['includeAll'], pulumi.decodeBool),
      latest: pulumi.decodeOptional(map['latest'], pulumi.decodeBool),
      parameterGroupFamily: pulumi.decodeOptional(
        map['parameterGroupFamily'],
        pulumi.decodeString,
      ),
      preferredMajorTargets: pulumi.decodeOptional(
        map['preferredMajorTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredUpgradeTargets: pulumi.decodeOptional(
        map['preferredUpgradeTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredVersions: pulumi.decodeOptional(
        map['preferredVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      supportedCharacterSets: pulumi.decodeOptional(
        map['supportedCharacterSets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedFeatureNames: pulumi.decodeOptional(
        map['supportedFeatureNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedModes: pulumi.decodeOptional(
        map['supportedModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedTimezones: pulumi.decodeOptional(
        map['supportedTimezones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportsCertificateRotationWithoutRestart: pulumi.decodeOptional(
        map['supportsCertificateRotationWithoutRestart'],
        pulumi.decodeBool,
      ),
      supportsGlobalDatabases: pulumi.decodeOptional(
        map['supportsGlobalDatabases'],
        pulumi.decodeBool,
      ),
      supportsIntegrations: pulumi.decodeOptional(
        map['supportsIntegrations'],
        pulumi.decodeBool,
      ),
      supportsLimitlessDatabase: pulumi.decodeOptional(
        map['supportsLimitlessDatabase'],
        pulumi.decodeBool,
      ),
      supportsLocalWriteForwarding: pulumi.decodeOptional(
        map['supportsLocalWriteForwarding'],
        pulumi.decodeBool,
      ),
      supportsLogExportsToCloudwatch: pulumi.decodeOptional(
        map['supportsLogExportsToCloudwatch'],
        pulumi.decodeBool,
      ),
      supportsParallelQuery: pulumi.decodeOptional(
        map['supportsParallelQuery'],
        pulumi.decodeBool,
      ),
      supportsReadReplica: pulumi.decodeOptional(
        map['supportsReadReplica'],
        pulumi.decodeBool,
      ),
      validMajorTargets: pulumi.decodeOptional(
        map['validMajorTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validMinorTargets: pulumi.decodeOptional(
        map['validMinorTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validUpgradeTargets: pulumi.decodeOptional(
        map['validUpgradeTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionActual: pulumi.decodeOptional(
        map['versionActual'],
        pulumi.decodeString,
      ),
      versionDescription: pulumi.decodeOptional(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
