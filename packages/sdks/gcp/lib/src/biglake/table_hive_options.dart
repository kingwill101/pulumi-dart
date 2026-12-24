// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_hive_options_storage_descriptor.dart';

class const TableHiveOptions({
  /// Stores user supplied Hive table parameters. An object containing a
  /// list of "key": value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Stores physical storage information on the data.
  /// Structure is documented below.
  final pulumi.Input<TableHiveOptionsStorageDescriptor?>? storageDescriptor,

  /// Hive table type. For example, MANAGED_TABLE, EXTERNAL_TABLE.
  final pulumi.Input<String?>? tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'storageDescriptor':
          ?pulumi.Input.mapOptionalInputValue<
            TableHiveOptionsStorageDescriptor,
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
        TableHiveOptionsStorageDescriptor.fromMap,
      ),
      tableType: pulumi.decodeOptionalInput(
        map['tableType'],
        pulumi.decodeString,
      ),
    );
  }
}
