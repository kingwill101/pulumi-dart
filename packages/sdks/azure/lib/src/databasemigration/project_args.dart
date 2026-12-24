// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasemigration_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_databasemigration_project_project_args_doc}
class const ProjectArgs({
  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specify the name of the database migration project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Name of the resource group in which to create the database migration project. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the database migration service where resource belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serviceName,

  /// The platform type of the migration source. Possible values are `MongoDb`, `MySQL`, `PostgreSql`, `SQL` and `Unknown`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourcePlatform,

  /// A mapping of tags to assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The platform type of the migration target. Possible values are `AzureDbForMySql`, `AzureDbForPostgreSql`, `MongoDb`, `SQLDB`, `SQLMI` and `Unknown`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'sourcePlatform': sourcePlatform,
      'tags': ?tags,
      'targetPlatform': targetPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sourcePlatform: pulumi.decodeInput(
        map['sourcePlatform'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetPlatform: pulumi.decodeInput(
        map['targetPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
