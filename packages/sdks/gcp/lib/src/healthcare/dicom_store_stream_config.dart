// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dicom_store_stream_config_bigquery_destination.dart';

class const DicomStoreStreamConfig({
  /// BigQueryDestination to include a fully qualified BigQuery table URI where DICOM instance metadata will be streamed.
  /// Structure is documented below.
  required final pulumi.Input<DicomStoreStreamConfigBigqueryDestination>
  bigqueryDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          pulumi.Input.mapInputValue<
            DicomStoreStreamConfigBigqueryDestination,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeObjectInput(
        map['bigqueryDestination'],
        DicomStoreStreamConfigBigqueryDestination.fromMap,
      ),
    );
  }
}
