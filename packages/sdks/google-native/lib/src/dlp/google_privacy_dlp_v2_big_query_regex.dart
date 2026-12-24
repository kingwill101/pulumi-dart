// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A pattern to match against one or more tables, datasets, or projects that contain BigQuery tables. At least one pattern must be specified. Regular expressions use RE2 [syntax](https://github.com/google/re2/wiki/Syntax); a guide can be found under the google/re2 repository on GitHub.
class const GooglePrivacyDlpV2BigQueryRegex({
  /// If unset, this property matches all datasets.
  final pulumi.Input<String?>? datasetIdRegex,

  /// For organizations, if unset, will match all projects. Has no effect for data profile configurations created within a project.
  final pulumi.Input<String?>? projectIdRegex,

  /// If unset, this property matches all tables.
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
