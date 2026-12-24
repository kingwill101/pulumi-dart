// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_filter_criteria_vulnerable_package_architecture.dart';
import 'filter_filter_criteria_vulnerable_package_epoch.dart';
import 'filter_filter_criteria_vulnerable_package_file_path.dart';
import 'filter_filter_criteria_vulnerable_package_name.dart';
import 'filter_filter_criteria_vulnerable_package_release.dart';
import 'filter_filter_criteria_vulnerable_package_source_lambda_layer_arn.dart';
import 'filter_filter_criteria_vulnerable_package_source_layer_hash.dart';
import 'filter_filter_criteria_vulnerable_package_version.dart';

class const FilterFilterCriteriaVulnerablePackage({
  /// (Optional) The architecture of the package. Documented below.
  final pulumi.Input<FilterFilterCriteriaVulnerablePackageArchitecture?>?
  architecture,

  /// (Optional) The epoch of the package. Documented below.
  final pulumi.Input<List<FilterFilterCriteriaVulnerablePackageEpoch>?>?
  epoches,

  /// (Optional) The name of the package. Documented below.
  final pulumi.Input<FilterFilterCriteriaVulnerablePackageFilePath?>? filePath,

  /// Name of the filter.
  final pulumi.Input<FilterFilterCriteriaVulnerablePackageName?>? name,

  /// (Optional) The release of the package. Documented below.
  final pulumi.Input<FilterFilterCriteriaVulnerablePackageRelease?>? release,

  /// (Optional) The ARN of the package's source lambda layer. Documented below.
  final pulumi.Input<
    FilterFilterCriteriaVulnerablePackageSourceLambdaLayerArn?
  >?
  sourceLambdaLayerArn,

  /// (Optional) The source layer hash of the package. Documented below.
  final pulumi.Input<FilterFilterCriteriaVulnerablePackageSourceLayerHash?>?
  sourceLayerHash,

  /// (Optional) The version of the package. Documented below.
  final pulumi.Input<FilterFilterCriteriaVulnerablePackageVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageArchitecture,
            Map<String, dynamic>
          >(architecture, (value) => value.toMap()),
      'epoches':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterFilterCriteriaVulnerablePackageEpoch>,
            List<Map<String, dynamic>>
          >(
            epoches,
            (value) =>
                pulumi.Input.encodeList<
                  FilterFilterCriteriaVulnerablePackageEpoch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filePath':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageFilePath,
            Map<String, dynamic>
          >(filePath, (value) => value.toMap()),
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageName,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'release':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageRelease,
            Map<String, dynamic>
          >(release, (value) => value.toMap()),
      'sourceLambdaLayerArn':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageSourceLambdaLayerArn,
            Map<String, dynamic>
          >(sourceLambdaLayerArn, (value) => value.toMap()),
      'sourceLayerHash':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageSourceLayerHash,
            Map<String, dynamic>
          >(sourceLayerHash, (value) => value.toMap()),
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFilterCriteriaVulnerablePackageVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalObjectInput(
        map['architecture'],
        FilterFilterCriteriaVulnerablePackageArchitecture.fromMap,
      ),
      epoches: pulumi.decodeOptionalInput(
        map['epoches'],
        (value) => pulumi.decodeObjectList(
          value,
          FilterFilterCriteriaVulnerablePackageEpoch.fromMap,
        ),
      ),
      filePath: pulumi.decodeOptionalObjectInput(
        map['filePath'],
        FilterFilterCriteriaVulnerablePackageFilePath.fromMap,
      ),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        FilterFilterCriteriaVulnerablePackageName.fromMap,
      ),
      release: pulumi.decodeOptionalObjectInput(
        map['release'],
        FilterFilterCriteriaVulnerablePackageRelease.fromMap,
      ),
      sourceLambdaLayerArn: pulumi.decodeOptionalObjectInput(
        map['sourceLambdaLayerArn'],
        FilterFilterCriteriaVulnerablePackageSourceLambdaLayerArn.fromMap,
      ),
      sourceLayerHash: pulumi.decodeOptionalObjectInput(
        map['sourceLayerHash'],
        FilterFilterCriteriaVulnerablePackageSourceLayerHash.fromMap,
      ),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        FilterFilterCriteriaVulnerablePackageVersion.fromMap,
      ),
    );
  }
}
