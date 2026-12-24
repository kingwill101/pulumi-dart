// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringAllConnectionString({
  /// The database service provides the highest level of resources to each SQL
  /// statement.
  required final pulumi.Input<String> high,

  /// The database service provides the least level of resources to each SQL
  /// statement.
  required final pulumi.Input<String> low,

  /// The database service provides a lower level of resources to each SQL
  /// statement.
  required final pulumi.Input<String> medium,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'high': high, 'low': low, 'medium': medium};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      high: pulumi.decodeInput(map['high'], pulumi.decodeString),
      low: pulumi.decodeInput(map['low'], pulumi.decodeString),
      medium: pulumi.decodeInput(map['medium'], pulumi.decodeString),
    );
  }
}
