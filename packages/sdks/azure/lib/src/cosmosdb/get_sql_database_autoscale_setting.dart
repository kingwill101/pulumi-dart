// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSqlDatabaseAutoscaleSetting({
  /// The maximum throughput of the SQL database (RU/s).
  required final pulumi.Input<int> maxThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxThroughput': maxThroughput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxThroughput: pulumi.decodeInput(map['maxThroughput'], pulumi.decodeInt),
    );
  }
}
