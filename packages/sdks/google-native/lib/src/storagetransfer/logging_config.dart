// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_config_log_action_states_item.dart';
import 'logging_config_log_actions_item.dart';

/// Specifies the logging behavior for transfer operations. For cloud-to-cloud transfers, logs are sent to Cloud Logging. See [Read transfer logs](https://cloud.google.com/storage-transfer/docs/read-transfer-logs) for details. For transfers to or from a POSIX file system, logs are stored in the Cloud Storage bucket that is the source or sink of the transfer. See [Managing Transfer for on-premises jobs] (https://cloud.google.com/storage-transfer/docs/managing-on-prem-jobs#viewing-logs) for details.
class const LoggingConfig({
  /// For transfers with a PosixFilesystem source, this option enables the Cloud Storage transfer logs for this transfer.
  final pulumi.Input<bool?>? enableOnpremGcsTransferLogs,

  /// States in which `log_actions` are logged. If empty, no logs are generated. Not supported for transfers with PosixFilesystem data sources; use enable_onprem_gcs_transfer_logs instead.
  final pulumi.Input<List<LoggingConfigLogActionStatesItem>?>? logActionStates,

  /// Specifies the actions to be logged. If empty, no logs are generated. Not supported for transfers with PosixFilesystem data sources; use enable_onprem_gcs_transfer_logs instead.
  final pulumi.Input<List<LoggingConfigLogActionsItem>?>? logActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableOnpremGcsTransferLogs': ?enableOnpremGcsTransferLogs,
      'logActionStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggingConfigLogActionStatesItem>,
            List<String>
          >(
            logActionStates,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingConfigLogActionStatesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'logActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggingConfigLogActionsItem>,
            List<String>
          >(
            logActions,
            (value) =>
                pulumi.Input.encodeList<LoggingConfigLogActionsItem, String>(
                  value,
                  (value) => value.wireValue,
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableOnpremGcsTransferLogs: pulumi.decodeOptionalInput(
        map['enableOnpremGcsTransferLogs'],
        pulumi.decodeBool,
      ),
      logActionStates: pulumi.decodeOptionalInput(
        map['logActionStates'],
        (value) => pulumi.decodeEnumList(
          value,
          LoggingConfigLogActionStatesItem.fromValue,
        ),
      ),
      logActions: pulumi.decodeOptionalInput(
        map['logActions'],
        (value) =>
            pulumi.decodeEnumList(value, LoggingConfigLogActionsItem.fromValue),
      ),
    );
  }
}
