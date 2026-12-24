// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_descriptor_response.dart';

/// Options of a Hive table.
class const HiveTableOptionsResponse({
  /// Stores user supplied Hive table parameters.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Stores physical storage information of the data.
  required final pulumi.Input<StorageDescriptorResponse> storageDescriptor,

  /// Hive table type. For example, MANAGED_TABLE, EXTERNAL_TABLE.
  required final pulumi.Input<String> tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': parameters,
      'storageDescriptor':
          pulumi.Input.mapInputValue<
            StorageDescriptorResponse,
            Map<String, dynamic>
          >(storageDescriptor, (value) => value.toMap()),
      'tableType': tableType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageDescriptor: pulumi.decodeObjectInput(
        map['storageDescriptor'],
        StorageDescriptorResponse.fromMap,
      ),
      tableType: pulumi.decodeInput(map['tableType'], pulumi.decodeString),
    );
  }
}
