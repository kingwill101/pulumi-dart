// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_input_response.dart';
import 'migrate_misync_complete_command_output_response.dart';
import 'odata_error_response.dart';

/// Properties for the command that completes online migration for an Azure SQL Database Managed Instance.
class const MigrateMISyncCompleteCommandPropertiesResponse({
  /// Command type.
  /// Expected value is 'Migrate.SqlServer.AzureDbSqlMi.Complete'.
  required final pulumi.Input<String> commandType,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Command input
  final pulumi.Input<MigrateMISyncCompleteCommandInputResponse?>? input,

  /// Command output. This is ignored if submitted.
  required final pulumi.Input<MigrateMISyncCompleteCommandOutputResponse>
  output,

  /// The state of the command. This is ignored if submitted.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commandType': commandType,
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
            MigrateMISyncCompleteCommandInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            MigrateMISyncCompleteCommandOutputResponse,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commandType: pulumi.decodeInput(map['commandType'], pulumi.decodeString),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateMISyncCompleteCommandInputResponse.fromMap,
      ),
      output: pulumi.decodeObjectInput(
        map['output'],
        MigrateMISyncCompleteCommandOutputResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
