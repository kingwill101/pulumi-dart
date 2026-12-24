// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_my_sql_azure_db_for_my_sql_offline_task_input_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates MySQL databases to Azure Database for MySQL for offline migrations
class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse?>?
  input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.MySql.AzureDbForMySql'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'commands': commands,
      'errors':
          pulumi.Input.mapInputValue<
            List<ODataErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ODataErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isCloneable': ?isCloneable,
      'output': output,
      'state': state,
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
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse.fromMap,
      ),
      isCloneable: pulumi.decodeOptionalInput(
        map['isCloneable'],
        pulumi.decodeBool,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
