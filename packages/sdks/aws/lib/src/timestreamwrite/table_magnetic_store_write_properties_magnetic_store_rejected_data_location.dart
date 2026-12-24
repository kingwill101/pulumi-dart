// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_magnetic_store_write_properties_magnetic_store_rejected_data_location_s3_configuration.dart';

class const TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocation({
  /// Configuration of an S3 location to write error reports for records rejected, asynchronously, during magnetic store writes. See `s3Configuration` Block below for more details.
  final pulumi.Input<
    TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocationS3Configuration?
  >?
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocationS3Configuration
            .fromMap,
      ),
    );
  }
}
