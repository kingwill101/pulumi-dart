// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Sql Server database on the Cloud SQL instance.
class const SqlServerDatabaseDetailsResponseSqladminV1beta4({
  /// The version of SQL Server with which the database is to be made compatible
  required final pulumi.Input<int> compatibilityLevel,

  /// The recovery model of a SQL Server database
  required final pulumi.Input<String> recoveryModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compatibilityLevel': compatibilityLevel,
      'recoveryModel': recoveryModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compatibilityLevel: pulumi.decodeInput(
        map['compatibilityLevel'],
        pulumi.decodeInt,
      ),
      recoveryModel: pulumi.decodeInput(
        map['recoveryModel'],
        pulumi.decodeString,
      ),
    );
  }
}
