// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobLoggingConfig({
  /// For transfers with a PosixFilesystem source, this option enables the Cloud Storage transfer logs for this transfer.
  final pulumi.Input<bool?>? enableOnPremGcsTransferLogs,

  /// States in which logActions are logged. Not supported for transfers with PosifxFilesystem data sources; use enableOnPremGcsTransferLogs instead.
  final pulumi.Input<List<String>?>? logActionStates,

  /// Specifies the actions to be logged. Not supported for transfers with PosifxFilesystem data sources; use enableOnPremGcsTransferLogs instead.
  final pulumi.Input<List<String>?>? logActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableOnPremGcsTransferLogs': ?enableOnPremGcsTransferLogs,
      'logActionStates': ?logActionStates,
      'logActions': ?logActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableOnPremGcsTransferLogs: pulumi.decodeOptionalInput(
        map['enableOnPremGcsTransferLogs'],
        pulumi.decodeBool,
      ),
      logActionStates: pulumi.decodeOptionalInput(
        map['logActionStates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logActions: pulumi.decodeOptionalInput(
        map['logActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
