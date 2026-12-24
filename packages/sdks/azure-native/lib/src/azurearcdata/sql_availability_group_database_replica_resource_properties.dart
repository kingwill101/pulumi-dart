// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of Arc Sql availability group database replica resource
class const SqlAvailabilityGroupDatabaseReplicaResourceProperties({
  /// the database name.
  final pulumi.Input<String?>? databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'databaseName': ?databaseName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
