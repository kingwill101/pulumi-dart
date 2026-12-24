// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings that will be leveraged for Netezza source partitioning.
class const NetezzaPartitionSettingsResponse({
  /// The name of the column in integer type that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionColumnName,

  /// The minimum value of column specified in partitionColumnName that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionLowerBound,

  /// The maximum value of column specified in partitionColumnName that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionColumnName': ?partitionColumnName,
      'partitionLowerBound': ?partitionLowerBound,
      'partitionUpperBound': ?partitionUpperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
