// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ElasticPoolPerDatabaseSettings({
  /// The maximum capacity any one database can consume.
  required final pulumi.Input<double> maxCapacity,

  /// The minimum capacity all databases are guaranteed.
  required final pulumi.Input<double> minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeNumber),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeNumber),
    );
  }
}
