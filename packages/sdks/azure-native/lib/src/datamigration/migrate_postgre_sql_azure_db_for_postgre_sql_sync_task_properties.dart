// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_input.dart';

/// Properties for the task that migrates PostgreSQL databases to Azure Database for PostgreSQL for online migrations
class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Task input
  final pulumi.Input<MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInput?>?
  input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'createdOn': ?createdOn,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isCloneable': ?isCloneable,
      'taskId': ?taskId,
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientData: pulumi.decodeOptionalInput(
        map['clientData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInput.fromMap,
      ),
      isCloneable: pulumi.decodeOptionalInput(
        map['isCloneable'],
        pulumi.decodeBool,
      ),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
