// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetBigQueryTargetFilterTablesIncludeRegexesPattern({
  /// if unset, this property matches all datasets
  final pulumi.Input<String?>? datasetIdRegex,

  /// For organizations, if unset, will match all projects. Has no effect for data profile configurations created within a project.
  final pulumi.Input<String?>? projectIdRegex,

  /// if unset, this property matches all tables
  final pulumi.Input<String?>? tableIdRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetIdRegex': ?datasetIdRegex,
      'projectIdRegex': ?projectIdRegex,
      'tableIdRegex': ?tableIdRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetIdRegex: pulumi.decodeOptionalInput(
        map['datasetIdRegex'],
        pulumi.decodeString,
      ),
      projectIdRegex: pulumi.decodeOptionalInput(
        map['projectIdRegex'],
        pulumi.decodeString,
      ),
      tableIdRegex: pulumi.decodeOptionalInput(
        map['tableIdRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
