// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_magnetic_store_write_property_magnetic_store_rejected_data_location.dart';

class const GetTableMagneticStoreWriteProperty({
  /// Flag that is set based on if magnetic store writes are enabled.
  required final pulumi.Input<bool> enableMagneticStoreWrites,

  /// Object containing the following attributes to describe error reports for records rejected during magnetic store writes.
  required final pulumi.Input<
    List<GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocation>
  >
  magneticStoreRejectedDataLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMagneticStoreWrites': enableMagneticStoreWrites,
      'magneticStoreRejectedDataLocations':
          pulumi.Input.mapInputValue<
            List<
              GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocation
            >,
            List<Map<String, dynamic>>
          >(
            magneticStoreRejectedDataLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMagneticStoreWrites: pulumi.decodeInput(
        map['enableMagneticStoreWrites'],
        pulumi.decodeBool,
      ),
      magneticStoreRejectedDataLocations: pulumi.decodeInput(
        map['magneticStoreRejectedDataLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocation
              .fromMap,
        ),
      ),
    );
  }
}
