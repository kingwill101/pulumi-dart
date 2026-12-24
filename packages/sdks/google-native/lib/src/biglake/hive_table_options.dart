// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_descriptor.dart';

/// Options of a Hive table.
class const HiveTableOptions({
  /// Stores user supplied Hive table parameters.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Stores physical storage information of the data.
  final pulumi.Input<StorageDescriptor?>? storageDescriptor,

  /// Hive table type. For example, MANAGED_TABLE, EXTERNAL_TABLE.
  final pulumi.Input<String?>? tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'storageDescriptor':
          ?pulumi.Input.mapOptionalInputValue<
            StorageDescriptor,
            Map<String, dynamic>
          >(storageDescriptor, (value) => value.toMap()),
      'tableType': ?tableType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageDescriptor: pulumi.decodeOptionalObjectInput(
        map['storageDescriptor'],
        StorageDescriptor.fromMap,
      ),
      tableType: pulumi.decodeOptionalInput(
        map['tableType'],
        pulumi.decodeString,
      ),
    );
  }
}
