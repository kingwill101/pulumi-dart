// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_result_post_scan_actions_result_response.dart';
import 'google_cloud_dataplex_v1_data_profile_result_profile_response.dart';
import 'google_cloud_dataplex_v1_scanned_data_response.dart';

/// DataProfileResult defines the output of DataProfileScan. Each field of the table will have field type specific profile result.
class const GoogleCloudDataplexV1DataProfileResultResponse({
  /// The result of post scan actions.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileResultPostScanActionsResultResponse
  >
  postScanActionsResult,

  /// The profile information per field.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileResultProfileResponse
  >
  profile,

  /// The count of rows scanned.
  required final pulumi.Input<String> rowCount,

  /// The data scanned for this result.
  required final pulumi.Input<GoogleCloudDataplexV1ScannedDataResponse>
  scannedData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postScanActionsResult':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileResultPostScanActionsResultResponse,
            Map<String, dynamic>
          >(postScanActionsResult, (value) => value.toMap()),
      'profile':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileResultProfileResponse,
            Map<String, dynamic>
          >(profile, (value) => value.toMap()),
      'rowCount': rowCount,
      'scannedData':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ScannedDataResponse,
            Map<String, dynamic>
          >(scannedData, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postScanActionsResult: pulumi.decodeObjectInput(
        map['postScanActionsResult'],
        GoogleCloudDataplexV1DataProfileResultPostScanActionsResultResponse
            .fromMap,
      ),
      profile: pulumi.decodeObjectInput(
        map['profile'],
        GoogleCloudDataplexV1DataProfileResultProfileResponse.fromMap,
      ),
      rowCount: pulumi.decodeInput(map['rowCount'], pulumi.decodeString),
      scannedData: pulumi.decodeObjectInput(
        map['scannedData'],
        GoogleCloudDataplexV1ScannedDataResponse.fromMap,
      ),
    );
  }
}
