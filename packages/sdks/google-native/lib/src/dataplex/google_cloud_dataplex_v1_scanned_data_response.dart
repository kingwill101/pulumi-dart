// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_scanned_data_incremental_field_response.dart';

/// The data scanned during processing (e.g. in incremental DataScan)
class const GoogleCloudDataplexV1ScannedDataResponse({
  /// The range denoted by values of an incremental field
  required final pulumi.Input<
    GoogleCloudDataplexV1ScannedDataIncrementalFieldResponse
  >
  incrementalField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incrementalField':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ScannedDataIncrementalFieldResponse,
            Map<String, dynamic>
          >(incrementalField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incrementalField: pulumi.decodeObjectInput(
        map['incrementalField'],
        GoogleCloudDataplexV1ScannedDataIncrementalFieldResponse.fromMap,
      ),
    );
  }
}
