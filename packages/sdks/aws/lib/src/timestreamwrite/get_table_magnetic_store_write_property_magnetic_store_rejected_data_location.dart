// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_magnetic_store_write_property_magnetic_store_rejected_data_location_s3_configuration.dart';

class const GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocation({
  /// Object containing the following attributes to describe the configuration of an s3 location to write error reports for records rejected.
  required final pulumi.Input<
    List<
      GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocationS3Configuration
    >
  >
  s3Configurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configurations':
          pulumi.Input.mapInputValue<
            List<
              GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocationS3Configuration
            >,
            List<Map<String, dynamic>>
          >(
            s3Configurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocationS3Configuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configurations: pulumi.decodeInput(
        map['s3Configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocationS3Configuration
              .fromMap,
        ),
      ),
    );
  }
}
