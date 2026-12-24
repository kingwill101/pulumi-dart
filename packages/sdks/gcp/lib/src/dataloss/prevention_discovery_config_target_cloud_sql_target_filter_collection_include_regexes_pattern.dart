// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexesPattern({
  /// Regex to test the database name against. If empty, all databases match.
  final pulumi.Input<String?>? databaseRegex,

  /// Regex to test the database resource's name against. An example of a database resource name is a table's name. Other database resource names like view names could be included in the future. If empty, all database resources match.'
  final pulumi.Input<String?>? databaseResourceNameRegex,

  /// Regex to test the instance name against. If empty, all instances match.
  final pulumi.Input<String?>? instanceRegex,

  /// For organizations, if unset, will match all projects. Has no effect for data profile configurations created within a project.
  final pulumi.Input<String?>? projectIdRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseRegex': ?databaseRegex,
      'databaseResourceNameRegex': ?databaseResourceNameRegex,
      'instanceRegex': ?instanceRegex,
      'projectIdRegex': ?projectIdRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseRegex: pulumi.decodeOptionalInput(
        map['databaseRegex'],
        pulumi.decodeString,
      ),
      databaseResourceNameRegex: pulumi.decodeOptionalInput(
        map['databaseResourceNameRegex'],
        pulumi.decodeString,
      ),
      instanceRegex: pulumi.decodeOptionalInput(
        map['instanceRegex'],
        pulumi.decodeString,
      ),
      projectIdRegex: pulumi.decodeOptionalInput(
        map['projectIdRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
