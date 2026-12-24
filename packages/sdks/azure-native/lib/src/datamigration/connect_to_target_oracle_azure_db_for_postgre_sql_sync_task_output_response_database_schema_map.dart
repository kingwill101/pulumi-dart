// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskOutputResponseDatabaseSchemaMap({
  final pulumi.Input<String?>? database,
  final pulumi.Input<List<String>?>? schemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'database': ?database, 'schemas': ?schemas};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      schemas: pulumi.decodeOptionalInput(
        map['schemas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
