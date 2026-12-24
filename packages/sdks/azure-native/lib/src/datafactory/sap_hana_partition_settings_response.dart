// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings that will be leveraged for SAP HANA source partitioning.
class const SapHanaPartitionSettingsResponse({
  /// The name of the column that will be used for proceeding range partitioning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionColumnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionColumnName': ?partitionColumnName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionColumnName: pulumi.decodeOptionalInput(
        map['partitionColumnName'],
        (value) => value,
      ),
    );
  }
}
