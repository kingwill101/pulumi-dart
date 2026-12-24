// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures workspace compilation overrides for a repository. Primarily used by the UI (`console.cloud.google.com`). `schema_suffix` and `table_prefix` can have a special expression - `${workspaceName}`, which refers to the workspace name from which the compilation results will be created. API callers are expected to resolve the expression in these overrides and provide them explicitly in `code_compilation_config` (https://cloud.google.com/dataform/reference/rest/v1beta1/projects.locations.repositories.compilationResults#codecompilationconfig) when creating workspace-scoped compilation results.
class const WorkspaceCompilationOverrides({
  /// Optional. The default database (Google Cloud project ID).
  final pulumi.Input<String?>? defaultDatabase,

  /// Optional. The suffix that should be appended to all schema (BigQuery dataset ID) names.
  final pulumi.Input<String?>? schemaSuffix,

  /// Optional. The prefix that should be prepended to all table names.
  final pulumi.Input<String?>? tablePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDatabase': ?defaultDatabase,
      'schemaSuffix': ?schemaSuffix,
      'tablePrefix': ?tablePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDatabase: pulumi.decodeOptionalInput(
        map['defaultDatabase'],
        pulumi.decodeString,
      ),
      schemaSuffix: pulumi.decodeOptionalInput(
        map['schemaSuffix'],
        pulumi.decodeString,
      ),
      tablePrefix: pulumi.decodeOptionalInput(
        map['tablePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
