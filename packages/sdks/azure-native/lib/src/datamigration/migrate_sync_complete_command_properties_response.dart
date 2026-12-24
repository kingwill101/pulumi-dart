// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_sync_complete_command_input_response.dart';
import 'migrate_sync_complete_command_output_response.dart';
import 'odata_error_response.dart';

/// Properties for the command that completes sync migration for a database.
class const MigrateSyncCompleteCommandPropertiesResponse({
  /// Command id
  final pulumi.Input<String?>? commandId,

  /// Command type.
  /// Expected value is 'Migrate.Sync.Complete.Database'.
  required final pulumi.Input<String> commandType,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Command input
  final pulumi.Input<MigrateSyncCompleteCommandInputResponse?>? input,

  /// Command output. This is ignored if submitted.
  required final pulumi.Input<MigrateSyncCompleteCommandOutputResponse> output,

  /// The state of the command. This is ignored if submitted.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commandId': ?commandId,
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
            MigrateSyncCompleteCommandInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            MigrateSyncCompleteCommandOutputResponse,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commandId: pulumi.decodeOptionalInput(
        map['commandId'],
        pulumi.decodeString,
      ),
      commandType: pulumi.decodeInput(map['commandType'], pulumi.decodeString),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateSyncCompleteCommandInputResponse.fromMap,
      ),
      output: pulumi.decodeObjectInput(
        map['output'],
        MigrateSyncCompleteCommandOutputResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
