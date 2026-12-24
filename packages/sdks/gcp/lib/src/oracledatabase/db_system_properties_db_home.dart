// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_system_properties_db_home_database.dart';

class const DbSystemPropertiesDbHome({
  /// Details of the Database resource.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/Database/
  /// Structure is documented below.
  required final pulumi.Input<DbSystemPropertiesDbHomeDatabase> database,

  /// A valid Oracle Database version. For a list of supported versions, use the
  /// ListDbVersions operation.
  required final pulumi.Input<String> dbVersion,

  /// The display name for the Database Home. The name does not have to
  /// be unique within your project.
  final pulumi.Input<String?>? displayName,

  /// Whether unified auditing is enabled for the Database Home.
  final pulumi.Input<bool?>? isUnifiedAuditingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database':
          pulumi.Input.mapInputValue<
            DbSystemPropertiesDbHomeDatabase,
            Map<String, dynamic>
          >(database, (value) => value.toMap()),
      'dbVersion': dbVersion,
      'displayName': ?displayName,
      'isUnifiedAuditingEnabled': ?isUnifiedAuditingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeObjectInput(
        map['database'],
        DbSystemPropertiesDbHomeDatabase.fromMap,
      ),
      dbVersion: pulumi.decodeInput(map['dbVersion'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isUnifiedAuditingEnabled: pulumi.decodeOptionalInput(
        map['isUnifiedAuditingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
