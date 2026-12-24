// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_neptune_get_engine_version_get_engine_version_args_doc}
/// Arguments for getEngineVersion.
/// {@endtemplate}
/// {@macro pulumi_neptune_get_engine_version_get_engine_version_args_doc}
class const GetEngineVersionArgs({
  /// Whether to return only default engine versions that match all other criteria. AWS may define multiple default versions for a given engine, so using `defaultOnly` alone does not guarantee that only one version will be returned. To ensure a single version is selected, consider combining this with `latest`. Note that default versions are defined by AWS and may not reflect the most recent engine version available.
  final pulumi.Input<bool?>? defaultOnly,

  /// DB engine. Must be `neptune`. Default is `neptune`.
  final pulumi.Input<String?>? engine,

  /// Whether to filter for engine versions that have a major target.
  final pulumi.Input<bool?>? hasMajorTarget,

  /// Whether to filter for engine versions that have a minor target.
  final pulumi.Input<bool?>? hasMinorTarget,

  /// Whether to return only the latest engine version that matches all other criteria. This differs from `defaultOnly`: AWS may define multiple defaults, and the latest version is not always marked as the default. As a result, `defaultOnly` may still return multiple versions, while `latest` selects a single version. The two options can be used together. **Note:** This argument uses a best-effort approach. Because AWS does not consistently provide version dates or standardized identifiers, the result may not always reflect the true latest version.
  final pulumi.Input<bool?>? latest,

  /// Name of a specific DB parameter group family. An example parameter group family is `neptune1.4`. For some versions, if this is provided, AWS returns no results.
  final pulumi.Input<String?>? parameterGroupFamily,

  /// Ordered list of preferred major engine versions.
  final pulumi.Input<List<String>?>? preferredMajorTargets,

  /// Ordered list of preferred upgrade engine versions.
  final pulumi.Input<List<String>?>? preferredUpgradeTargets,

  /// Ordered list of preferred engine versions. The first match in this list will be returned. If no preferred matches are found and the original search returned more than one result, an error is returned. If both the `version` and `preferredVersions` arguments are not configured, the data source will return the default version for the engine.
  final pulumi.Input<List<String>?>? preferredVersions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Version of the DB engine. For example, `1.0.1.0`, `1.0.2.2`, and `1.0.3.0`. If both the `version` and `preferredVersions` arguments are not configured, the data source will return the default version for the engine.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultOnly': ?defaultOnly,
      'engine': ?engine,
      'hasMajorTarget': ?hasMajorTarget,
      'hasMinorTarget': ?hasMinorTarget,
      'latest': ?latest,
      'parameterGroupFamily': ?parameterGroupFamily,
      'preferredMajorTargets': ?preferredMajorTargets,
      'preferredUpgradeTargets': ?preferredUpgradeTargets,
      'preferredVersions': ?preferredVersions,
      'region': ?region,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultOnly: pulumi.decodeOptionalInput(
        map['defaultOnly'],
        pulumi.decodeBool,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      hasMajorTarget: pulumi.decodeOptionalInput(
        map['hasMajorTarget'],
        pulumi.decodeBool,
      ),
      hasMinorTarget: pulumi.decodeOptionalInput(
        map['hasMinorTarget'],
        pulumi.decodeBool,
      ),
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeBool),
      parameterGroupFamily: pulumi.decodeOptionalInput(
        map['parameterGroupFamily'],
        pulumi.decodeString,
      ),
      preferredMajorTargets: pulumi.decodeOptionalInput(
        map['preferredMajorTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredUpgradeTargets: pulumi.decodeOptionalInput(
        map['preferredUpgradeTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredVersions: pulumi.decodeOptionalInput(
        map['preferredVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
