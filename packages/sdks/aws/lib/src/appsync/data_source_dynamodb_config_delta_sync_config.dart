// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceDynamodbConfigDeltaSyncConfig({
  /// Number of minutes that an Item is stored in the data source.
  final pulumi.Input<int?>? baseTableTtl,

  /// Table name.
  required final pulumi.Input<String> deltaSyncTableName,

  /// Number of minutes that a Delta Sync log entry is stored in the Delta Sync table.
  final pulumi.Input<int?>? deltaSyncTableTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseTableTtl': ?baseTableTtl,
      'deltaSyncTableName': deltaSyncTableName,
      'deltaSyncTableTtl': ?deltaSyncTableTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseTableTtl: pulumi.decodeOptionalInput(
        map['baseTableTtl'],
        pulumi.decodeInt,
      ),
      deltaSyncTableName: pulumi.decodeInput(
        map['deltaSyncTableName'],
        pulumi.decodeString,
      ),
      deltaSyncTableTtl: pulumi.decodeOptionalInput(
        map['deltaSyncTableTtl'],
        pulumi.decodeInt,
      ),
    );
  }
}
