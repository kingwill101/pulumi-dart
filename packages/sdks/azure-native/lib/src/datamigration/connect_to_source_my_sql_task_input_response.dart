// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_sql_connection_info_response.dart';

/// Input for the task that validates MySQL database connection
class ConnectToSourceMySqlTaskInputResponse {
  /// Permission group for validations
  final pulumi.Input<String?>? checkPermissionsGroup;

  /// Flag for whether or not the migration is offline
  final pulumi.Input<bool?>? isOfflineMigration;

  /// Information for connecting to MySQL source
  final pulumi.Input<MySqlConnectionInfoResponse> sourceConnectionInfo;

  /// Target Platform for the migration
  final pulumi.Input<String?>? targetPlatform;

  /// Creates a new [ConnectToSourceMySqlTaskInputResponse].
  /// [checkPermissionsGroup] Permission group for validations
  /// [isOfflineMigration] Flag for whether or not the migration is offline
  /// [sourceConnectionInfo] Information for connecting to MySQL source
  /// [targetPlatform] Target Platform for the migration
  new({
    this.checkPermissionsGroup,
    pulumi.Input<bool?>? isOfflineMigration,
    required this.sourceConnectionInfo,
    this.targetPlatform,
  }) : isOfflineMigration = isOfflineMigration ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPermissionsGroup': ?checkPermissionsGroup,
      'isOfflineMigration': ?isOfflineMigration,
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            MySqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'targetPlatform': ?targetPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPermissionsGroup: pulumi.decodeOptionalInput(
        map['checkPermissionsGroup'],
        pulumi.decodeString,
      ),
      isOfflineMigration: pulumi.decodeOptionalInput(
        map['isOfflineMigration'],
        pulumi.decodeBool,
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        MySqlConnectionInfoResponse.fromMap,
      ),
      targetPlatform: pulumi.decodeOptionalInput(
        map['targetPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
