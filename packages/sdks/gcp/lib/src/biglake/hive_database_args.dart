// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_biglake_hive_database_hive_database_args_doc}
/// The set of arguments for HiveDatabase.
/// {@endtemplate}
/// {@macro pulumi_biglake_hive_database_hive_database_args_doc}
class const HiveDatabaseArgs({
  /// Hive catalog where the database to create is located.
  required final pulumi.Input<String> catalog,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the database.
  final pulumi.Input<String?>? description,

  /// Cloud Storage location path where the database exists. If unspecified, the database will be stored in the catalog location.
  /// Format: gs://bucket/path/to/database
  final pulumi.Input<String?>? locationUri,

  /// Database to create.
  final pulumi.Input<String?>? name,

  /// Additional parameters associated with the database.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': catalog,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'locationUri': ?locationUri,
      'name': ?name,
      'parameters': ?parameters,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeInput(map['catalog'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      locationUri: pulumi.decodeOptionalInput(
        map['locationUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
