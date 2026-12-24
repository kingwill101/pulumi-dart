// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Summary of database results in the migration
class const DatabaseSummaryResultResponse({
  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Wildcard string prefix to use for querying all errors of the item
  required final pulumi.Input<String> errorPrefix,

  /// Number of successfully completed items
  required final pulumi.Input<double> itemsCompletedCount,

  /// Number of items
  required final pulumi.Input<double> itemsCount,

  /// Name of the item
  required final pulumi.Input<String> name,

  /// Wildcard string prefix to use for querying all sub-tem results of the item
  required final pulumi.Input<String> resultPrefix,

  /// Size of the database in megabytes
  required final pulumi.Input<double> sizeMB,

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
      'itemsCompletedCount': itemsCompletedCount,
      'itemsCount': itemsCount,
      'name': name,
      'resultPrefix': resultPrefix,
      'sizeMB': sizeMB,
      'startedOn': startedOn,
      'state': state,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      errorPrefix: pulumi.decodeInput(map['errorPrefix'], pulumi.decodeString),
      itemsCompletedCount: pulumi.decodeInput(
        map['itemsCompletedCount'],
        pulumi.decodeNumber,
      ),
      itemsCount: pulumi.decodeInput(map['itemsCount'], pulumi.decodeNumber),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resultPrefix: pulumi.decodeInput(
        map['resultPrefix'],
        pulumi.decodeString,
      ),
      sizeMB: pulumi.decodeInput(map['sizeMB'], pulumi.decodeNumber),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
