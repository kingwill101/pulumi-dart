// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_engine_version_filter.dart';

/// {@template pulumi_rds_get_engine_version_get_engine_version_args_doc}
/// Arguments for getEngineVersion.
/// {@endtemplate}
/// {@macro pulumi_rds_get_engine_version_get_engine_version_args_doc}
class const GetEngineVersionArgs({
  /// Whether the engine version must be an AWS-defined default version. Some engines have multiple default versions, such as for each major version. Using `defaultOnly` may help avoid `multiple RDS engine versions` errors. See also `latest`.
  final pulumi.Input<bool?>? defaultOnly,

  /// Database engine. Engine values include `aurora`, `aurora-mysql`, `aurora-postgresql`, `docdb`, `mariadb`, `mysql`, `neptune`, `oracle-ee`, `oracle-se`, `oracle-se1`, `oracle-se2`, `postgres`, `sqlserver-ee`, `sqlserver-ex`, `sqlserver-se`, and `sqlserver-web`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> engine,

  /// Configuration block for filtering versions. See `filter` Block below.
  final pulumi.Input<List<GetEngineVersionFilter>?>? filters,

  /// Whether the engine version must have one or more major upgrade targets. Not including `hasMajorTarget` or setting it to `false` doesn't imply that there's no corresponding major upgrade target for the engine version.
  final pulumi.Input<bool?>? hasMajorTarget,

  /// Whether the engine version must have one or more minor upgrade targets. Not including `hasMinorTarget` or setting it to `false` doesn't imply that there's no corresponding minor upgrade target for the engine version.
  final pulumi.Input<bool?>? hasMinorTarget,

  /// Whether the engine version `status` can either be `deprecated` or `available`. When not set or set to `false`, the engine version `status` will always be `available`.
  final pulumi.Input<bool?>? includeAll,

  /// Whether the engine version is the most recent version matching the other criteria. This is different from `defaultOnly` in important ways: "default" relies on AWS-defined defaults, the latest version isn't always the default, and AWS might have multiple default versions for an engine. As a result, `defaultOnly` might not prevent errors from `multiple RDS engine versions`, while `latest` will. (`latest` can be used with `defaultOnly`.) **Note:** The data source uses a best-effort approach at selecting the latest version. Due to the complexity of version identifiers across engines and incomplete version date information provided by AWS, using `latest` may not always result in the engine version being the actual latest version.
  final pulumi.Input<bool?>? latest,

  /// Name of a specific database parameter group family. Examples of parameter group families are `mysql8.0`, `mariadb10.4`, and `postgres12`.
  final pulumi.Input<String?>? parameterGroupFamily,

  /// Ordered list of preferred major version upgrade targets. The engine version will be the first match in the list unless the `latest` parameter is set to `true`. The engine version will be the default version if you don't include any criteria, such as `preferredMajorTargets`.
  final pulumi.Input<List<String>?>? preferredMajorTargets,

  /// Ordered list of preferred version upgrade targets. The engine version will be the first match in this list unless the `latest` parameter is set to `true`. The engine version will be the default version if you don't include any criteria, such as `preferredUpgradeTargets`.
  final pulumi.Input<List<String>?>? preferredUpgradeTargets,

  /// Ordered list of preferred versions. The engine version will be the first match in this list unless the `latest` parameter is set to `true`. The engine version will be the default version if you don't include any criteria, such as `preferredVersions`.
  final pulumi.Input<List<String>?>? preferredVersions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Engine version. For example, `5.7.22`, `10.1.34`, or `12.3`. `version` can be a partial version identifier which can result in `multiple RDS engine versions` errors unless the `latest` parameter is set to `true`. The engine version will be the default version if you don't include any criteria, such as `version`. **NOTE:** In a future Terraform AWS provider version, `version` will only contain the version information you configure and not the complete version information that the data source gets from AWS. Instead, that version information will be available in the `versionActual` attribute.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultOnly': ?defaultOnly,
      'engine': engine,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetEngineVersionFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetEngineVersionFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hasMajorTarget': ?hasMajorTarget,
      'hasMinorTarget': ?hasMinorTarget,
      'includeAll': ?includeAll,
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
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetEngineVersionFilter.fromMap),
      ),
      hasMajorTarget: pulumi.decodeOptionalInput(
        map['hasMajorTarget'],
        pulumi.decodeBool,
      ),
      hasMinorTarget: pulumi.decodeOptionalInput(
        map['hasMinorTarget'],
        pulumi.decodeBool,
      ),
      includeAll: pulumi.decodeOptionalInput(
        map['includeAll'],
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
