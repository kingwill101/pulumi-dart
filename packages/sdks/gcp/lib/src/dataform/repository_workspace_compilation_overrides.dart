// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryWorkspaceCompilationOverrides({
  /// The default database (Google Cloud project ID).
  final pulumi.Input<String?>? defaultDatabase,

  /// The suffix that should be appended to all schema (BigQuery dataset ID) names.
  final pulumi.Input<String?>? schemaSuffix,

  /// The prefix that should be prepended to all table names.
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
