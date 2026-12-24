// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersSnowflake({
  /// Database to which to connect.
  required final pulumi.Input<String> database,

  /// Host to which to connect.
  required final pulumi.Input<String> host,

  /// Warehouse to which to connect.
  required final pulumi.Input<String> warehouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'host': host,
      'warehouse': warehouse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      warehouse: pulumi.decodeInput(map['warehouse'], pulumi.decodeString),
    );
  }
}
