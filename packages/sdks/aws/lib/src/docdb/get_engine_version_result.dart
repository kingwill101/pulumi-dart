// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEngineVersion.
class const GetEngineVersionResult({
  final String? engine,

  /// Description of the database engine.
  final String? engineDescription,

  /// Set of log types that the database engine has available for export to CloudWatch Logs.
  final List<String>? exportableLogTypes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parameterGroupFamily,
  final List<String>? preferredVersions,
  final String? region,

  /// Indicates whether the engine version supports exporting the log types specified by `exportableLogTypes` to CloudWatch Logs.
  final bool? supportsLogExportsToCloudwatch,

  /// A set of engine versions that this database engine version can be upgraded to.
  final List<String>? validUpgradeTargets,
  final String? version,

  /// Description of the database engine version.
  final String? versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?engine,
      'engineDescription': ?engineDescription,
      'exportableLogTypes': ?exportableLogTypes,
      'id': ?id,
      'parameterGroupFamily': ?parameterGroupFamily,
      'preferredVersions': ?preferredVersions,
      'region': ?region,
      'supportsLogExportsToCloudwatch': ?supportsLogExportsToCloudwatch,
      'validUpgradeTargets': ?validUpgradeTargets,
      'version': ?version,
      'versionDescription': ?versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineDescription: pulumi.decodeOptional(
        map['engineDescription'],
        pulumi.decodeString,
      ),
      exportableLogTypes: pulumi.decodeOptional(
        map['exportableLogTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parameterGroupFamily: pulumi.decodeOptional(
        map['parameterGroupFamily'],
        pulumi.decodeString,
      ),
      preferredVersions: pulumi.decodeOptional(
        map['preferredVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      supportsLogExportsToCloudwatch: pulumi.decodeOptional(
        map['supportsLogExportsToCloudwatch'],
        pulumi.decodeBool,
      ),
      validUpgradeTargets: pulumi.decodeOptional(
        map['validUpgradeTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionDescription: pulumi.decodeOptional(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
