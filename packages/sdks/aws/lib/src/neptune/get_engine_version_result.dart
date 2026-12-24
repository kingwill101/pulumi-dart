// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEngineVersion.
class const GetEngineVersionResult({
  /// Default character set for the engine version.
  final String? defaultCharacterSet,
  final bool? defaultOnly,
  final String? engine,

  /// Description of the database engine.
  final String? engineDescription,

  /// Set of log types that the database engine has available for export to CloudWatch Logs.
  final List<String>? exportableLogTypes,
  final bool? hasMajorTarget,
  final bool? hasMinorTarget,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? latest,
  final String? parameterGroupFamily,
  final List<String>? preferredMajorTargets,
  final List<String>? preferredUpgradeTargets,
  final List<String>? preferredVersions,
  final String? region,

  /// Set of character sets supported by this engine version.
  final List<String>? supportedCharacterSets,

  /// Set of time zones supported by this engine.
  final List<String>? supportedTimezones,

  /// Whether the engine version supports global databases.
  final bool? supportsGlobalDatabases,

  /// Whether the engine version supports exporting the log types specified by `exportableLogTypes` to CloudWatch Logs.
  final bool? supportsLogExportsToCloudwatch,

  /// Whether the database engine version supports read replicas.
  final bool? supportsReadReplica,

  /// Set of valid major engine versions that this version can be upgraded to.
  final List<String>? validMajorTargets,

  /// Set of valid minor engine versions that this version can be upgraded to.
  final List<String>? validMinorTargets,

  /// Set of engine versions that this database engine version can be upgraded to.
  final List<String>? validUpgradeTargets,
  final String? version,

  /// Actual engine version returned by the API.
  final String? versionActual,

  /// Description of the database engine version.
  final String? versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultCharacterSet': ?defaultCharacterSet,
      'defaultOnly': ?defaultOnly,
      'engine': ?engine,
      'engineDescription': ?engineDescription,
      'exportableLogTypes': ?exportableLogTypes,
      'hasMajorTarget': ?hasMajorTarget,
      'hasMinorTarget': ?hasMinorTarget,
      'id': ?id,
      'latest': ?latest,
      'parameterGroupFamily': ?parameterGroupFamily,
      'preferredMajorTargets': ?preferredMajorTargets,
      'preferredUpgradeTargets': ?preferredUpgradeTargets,
      'preferredVersions': ?preferredVersions,
      'region': ?region,
      'supportedCharacterSets': ?supportedCharacterSets,
      'supportedTimezones': ?supportedTimezones,
      'supportsGlobalDatabases': ?supportsGlobalDatabases,
      'supportsLogExportsToCloudwatch': ?supportsLogExportsToCloudwatch,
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
      hasMajorTarget: pulumi.decodeOptional(
        map['hasMajorTarget'],
        pulumi.decodeBool,
      ),
      hasMinorTarget: pulumi.decodeOptional(
        map['hasMinorTarget'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      supportedCharacterSets: pulumi.decodeOptional(
        map['supportedCharacterSets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedTimezones: pulumi.decodeOptional(
        map['supportedTimezones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportsGlobalDatabases: pulumi.decodeOptional(
        map['supportsGlobalDatabases'],
        pulumi.decodeBool,
      ),
      supportsLogExportsToCloudwatch: pulumi.decodeOptional(
        map['supportsLogExportsToCloudwatch'],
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
