// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_restore_resource_response.dart';
import 'gremlin_database_restore_resource_response.dart';

/// Parameters to indicate the information about the restore.
class const RestoreParametersResponse({
  /// List of specific databases available for restore.
  final pulumi.Input<List<DatabaseRestoreResourceResponse>?>?
  databasesToRestore,

  /// List of specific gremlin databases available for restore.
  final pulumi.Input<List<GremlinDatabaseRestoreResourceResponse>?>?
  gremlinDatabasesToRestore,

  /// Describes the mode of the restore.
  final pulumi.Input<String?>? restoreMode,

  /// The id of the restorable database account from which the restore has to be initiated. For example: /subscriptions/{subscriptionId}/providers/Microsoft.DocumentDB/locations/{location}/restorableDatabaseAccounts/{restorableDatabaseAccountName}
  final pulumi.Input<String?>? restoreSource,

  /// Time to which the account has to be restored (ISO-8601 format).
  final pulumi.Input<String?>? restoreTimestampInUtc,

  /// Specifies whether the restored account will have Time-To-Live disabled upon the successful restore.
  final pulumi.Input<bool?>? restoreWithTtlDisabled,

  /// The source backup location for restore.
  final pulumi.Input<String?>? sourceBackupLocation,

  /// List of specific tables available for restore.
  final pulumi.Input<List<String>?>? tablesToRestore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databasesToRestore':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseRestoreResourceResponse>,
            List<Map<String, dynamic>>
          >(
            databasesToRestore,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseRestoreResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gremlinDatabasesToRestore':
          ?pulumi.Input.mapOptionalInputValue<
            List<GremlinDatabaseRestoreResourceResponse>,
            List<Map<String, dynamic>>
          >(
            gremlinDatabasesToRestore,
            (value) =>
                pulumi.Input.encodeList<
                  GremlinDatabaseRestoreResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restoreMode': ?restoreMode,
      'restoreSource': ?restoreSource,
      'restoreTimestampInUtc': ?restoreTimestampInUtc,
      'restoreWithTtlDisabled': ?restoreWithTtlDisabled,
      'sourceBackupLocation': ?sourceBackupLocation,
      'tablesToRestore': ?tablesToRestore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databasesToRestore: pulumi.decodeOptionalInput(
        map['databasesToRestore'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseRestoreResourceResponse.fromMap,
        ),
      ),
      gremlinDatabasesToRestore: pulumi.decodeOptionalInput(
        map['gremlinDatabasesToRestore'],
        (value) => pulumi.decodeObjectList(
          value,
          GremlinDatabaseRestoreResourceResponse.fromMap,
        ),
      ),
      restoreMode: pulumi.decodeOptionalInput(
        map['restoreMode'],
        pulumi.decodeString,
      ),
      restoreSource: pulumi.decodeOptionalInput(
        map['restoreSource'],
        pulumi.decodeString,
      ),
      restoreTimestampInUtc: pulumi.decodeOptionalInput(
        map['restoreTimestampInUtc'],
        pulumi.decodeString,
      ),
      restoreWithTtlDisabled: pulumi.decodeOptionalInput(
        map['restoreWithTtlDisabled'],
        pulumi.decodeBool,
      ),
      sourceBackupLocation: pulumi.decodeOptionalInput(
        map['sourceBackupLocation'],
        pulumi.decodeString,
      ),
      tablesToRestore: pulumi.decodeOptionalInput(
        map['tablesToRestore'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
