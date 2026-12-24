// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings that will be leveraged for SAP table source partitioning.
class const SapTablePartitionSettingsResponse({
  /// The maximum value of partitions the table will be split into. Type: integer (or Expression with resultType string).
  final pulumi.Input<dynamic>? maxPartitionsNumber,

  /// The name of the column that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionColumnName,

  /// The minimum value of column specified in partitionColumnName that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionLowerBound,

  /// The maximum value of column specified in partitionColumnName that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPartitionsNumber': ?maxPartitionsNumber,
      'partitionColumnName': ?partitionColumnName,
      'partitionLowerBound': ?partitionLowerBound,
      'partitionUpperBound': ?partitionUpperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPartitionsNumber: pulumi.decodeOptionalInput(
        map['maxPartitionsNumber'],
        (value) => value,
      ),
      partitionColumnName: pulumi.decodeOptionalInput(
        map['partitionColumnName'],
        (value) => value,
      ),
      partitionLowerBound: pulumi.decodeOptionalInput(
        map['partitionLowerBound'],
        (value) => value,
      ),
      partitionUpperBound: pulumi.decodeOptionalInput(
        map['partitionUpperBound'],
        (value) => value,
      ),
    );
  }
}
