// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_healthcare_v1beta1_dicom_big_query_destination_write_disposition.dart';

/// The BigQuery table where the server writes output.
class const GoogleCloudHealthcareV1beta1DicomBigQueryDestination({
  /// Use `write_disposition` instead. If `write_disposition` is specified, this parameter is ignored. force=false is equivalent to write_disposition=WRITE_EMPTY and force=true is equivalent to write_disposition=WRITE_TRUNCATE.
  final pulumi.Input<bool?>? force,

  /// BigQuery URI to a table, up to 2000 characters long, in the format `bq://projectId.bqDatasetId.tableId`
  final pulumi.Input<String?>? tableUri,

  /// Determines whether the existing table in the destination is to be overwritten or appended to. If a write_disposition is specified, the `force` parameter is ignored.
  final pulumi.Input<
    GoogleCloudHealthcareV1beta1DicomBigQueryDestinationWriteDisposition?
  >?
  writeDisposition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'force': ?force,
      'tableUri': ?tableUri,
      'writeDisposition':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudHealthcareV1beta1DicomBigQueryDestinationWriteDisposition,
            String
          >(writeDisposition, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      tableUri: pulumi.decodeOptionalInput(
        map['tableUri'],
        pulumi.decodeString,
      ),
      writeDisposition: pulumi.decodeEnumOptionalInput(
        map['writeDisposition'],
        GoogleCloudHealthcareV1beta1DicomBigQueryDestinationWriteDisposition
            .fromValue,
      ),
    );
  }
}
