// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_magnetic_store_write_properties_magnetic_store_rejected_data_location.dart';

class const TableMagneticStoreWriteProperties({
  /// Whether to enable magnetic store writes.
  final pulumi.Input<bool?>? enableMagneticStoreWrites,

  /// Location to write error reports for records rejected asynchronously during magnetic store writes. See `magneticStoreRejectedDataLocation` Block below for more details.
  final pulumi.Input<
    TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocation?
  >?
  magneticStoreRejectedDataLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMagneticStoreWrites': ?enableMagneticStoreWrites,
      'magneticStoreRejectedDataLocation':
          ?pulumi.Input.mapOptionalInputValue<
            TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocation,
            Map<String, dynamic>
          >(magneticStoreRejectedDataLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMagneticStoreWrites: pulumi.decodeOptionalInput(
        map['enableMagneticStoreWrites'],
        pulumi.decodeBool,
      ),
      magneticStoreRejectedDataLocation: pulumi.decodeOptionalObjectInput(
        map['magneticStoreRejectedDataLocation'],
        TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocation
            .fromMap,
      ),
    );
  }
}
