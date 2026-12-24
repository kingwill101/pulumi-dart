// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app.dart';
import 'database_info.dart';

/// {@template pulumi_datamigration_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_datamigration_project_args_doc}
class const ProjectArgs({
  /// Field that defines the Azure active directory application info, used to connect to the target Azure resource
  final pulumi.Input<AzureActiveDirectoryApp?>? azureAuthenticationInfo,

  /// List of DatabaseInfo
  final pulumi.Input<List<DatabaseInfo>?>? databasesInfo,

  /// Name of the resource group
  required final pulumi.Input<String> groupName,
  final pulumi.Input<String?>? location,

  /// Name of the project
  final pulumi.Input<String?>? projectName,

  /// Name of the service
  required final pulumi.Input<String> serviceName,

  /// Information for connecting to source
  final pulumi.Input<dynamic>? sourceConnectionInfo,

  /// Source platform for the project
  required final pulumi.Input<dynamic> sourcePlatform,
  final pulumi.Input<Map<String, String>?>? tags,

  /// Information for connecting to target
  final pulumi.Input<dynamic>? targetConnectionInfo,

  /// Target platform for the project
  required final pulumi.Input<dynamic> targetPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureAuthenticationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectoryApp,
            Map<String, dynamic>
          >(azureAuthenticationInfo, (value) => value.toMap()),
      'databasesInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInfo>,
            List<Map<String, dynamic>>
          >(
            databasesInfo,
            (value) =>
                pulumi.Input.encodeList<DatabaseInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'groupName': groupName,
      'location': ?location,
      'projectName': ?projectName,
      'serviceName': serviceName,
      'sourceConnectionInfo': ?sourceConnectionInfo,
      'sourcePlatform': sourcePlatform,
      'tags': ?tags,
      'targetConnectionInfo': ?targetConnectionInfo,
      'targetPlatform': targetPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureAuthenticationInfo: pulumi.decodeOptionalObjectInput(
        map['azureAuthenticationInfo'],
        AzureActiveDirectoryApp.fromMap,
      ),
      databasesInfo: pulumi.decodeOptionalInput(
        map['databasesInfo'],
        (value) => pulumi.decodeObjectList(value, DatabaseInfo.fromMap),
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sourceConnectionInfo: pulumi.decodeOptionalInput(
        map['sourceConnectionInfo'],
        (value) => value,
      ),
      sourcePlatform: pulumi.decodeInput(
        map['sourcePlatform'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetConnectionInfo: pulumi.decodeOptionalInput(
        map['targetConnectionInfo'],
        (value) => value,
      ),
      targetPlatform: pulumi.decodeInput(
        map['targetPlatform'],
        (value) => value,
      ),
    );
  }
}
