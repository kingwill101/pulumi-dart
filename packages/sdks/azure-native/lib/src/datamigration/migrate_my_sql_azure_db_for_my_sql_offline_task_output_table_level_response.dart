// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse({
  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Wildcard string prefix to use for querying all errors of the item
  required final pulumi.Input<String> errorPrefix,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Number of successfully completed items
  required final pulumi.Input<double> itemsCompletedCount,

  /// Number of items
  required final pulumi.Input<double> itemsCount,

  /// Last time the storage was updated
  required final pulumi.Input<String> lastStorageUpdate,

  /// Name of the item
  required final pulumi.Input<String> objectName,

  /// Wildcard string prefix to use for querying all sub-tem results of the item
  required final pulumi.Input<String> resultPrefix,

  /// Result type
  /// Expected value is 'TableLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of migration
  required final pulumi.Input<String> state,

  /// Status message
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endedOn': endedOn,
      'errorPrefix': errorPrefix,
      'id': id,
      'itemsCompletedCount': itemsCompletedCount,
      'itemsCount': itemsCount,
      'lastStorageUpdate': lastStorageUpdate,
      'objectName': objectName,
      'resultPrefix': resultPrefix,
      'resultType': resultType,
      'startedOn': startedOn,
      'state': state,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      errorPrefix: pulumi.decodeInput(map['errorPrefix'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      itemsCompletedCount: pulumi.decodeInput(
        map['itemsCompletedCount'],
        pulumi.decodeNumber,
      ),
      itemsCount: pulumi.decodeInput(map['itemsCount'], pulumi.decodeNumber),
      lastStorageUpdate: pulumi.decodeInput(
        map['lastStorageUpdate'],
        pulumi.decodeString,
      ),
      objectName: pulumi.decodeInput(map['objectName'], pulumi.decodeString),
      resultPrefix: pulumi.decodeInput(
        map['resultPrefix'],
        pulumi.decodeString,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
