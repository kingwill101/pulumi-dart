// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_result_profile_field_profile_info_double_field_info_response.dart';
import 'google_cloud_dataplex_v1_data_profile_result_profile_field_profile_info_integer_field_info_response.dart';
import 'google_cloud_dataplex_v1_data_profile_result_profile_field_profile_info_string_field_info_response.dart';
import 'google_cloud_dataplex_v1_data_profile_result_profile_field_profile_info_top_nvalue_response.dart';

/// The profile information for each field type.
class const GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoResponse({
  /// Ratio of rows with distinct values against total scanned rows. Not available for complex non-groupable field type RECORD and fields with REPEATABLE mode.
  required final pulumi.Input<double> distinctRatio,

  /// Double type field information.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoDoubleFieldInfoResponse
  >
  doubleProfile,

  /// Integer type field information.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoIntegerFieldInfoResponse
  >
  integerProfile,

  /// Ratio of rows with null value against total scanned rows.
  required final pulumi.Input<double> nullRatio,

  /// String type field information.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoStringFieldInfoResponse
  >
  stringProfile,

  /// The list of top N non-null values, frequency and ratio with which they occur in the scanned data. N is 10 or equal to the number of distinct values in the field, whichever is smaller. Not available for complex non-groupable field type RECORD and fields with REPEATABLE mode.
  required final pulumi.Input<
    List<
      GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoTopNValueResponse
    >
  >
  topNValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distinctRatio': distinctRatio,
      'doubleProfile':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoDoubleFieldInfoResponse,
            Map<String, dynamic>
          >(doubleProfile, (value) => value.toMap()),
      'integerProfile':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoIntegerFieldInfoResponse,
            Map<String, dynamic>
          >(integerProfile, (value) => value.toMap()),
      'nullRatio': nullRatio,
      'stringProfile':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoStringFieldInfoResponse,
            Map<String, dynamic>
          >(stringProfile, (value) => value.toMap()),
      'topNValues':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoTopNValueResponse
            >,
            List<Map<String, dynamic>>
          >(
            topNValues,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoTopNValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distinctRatio: pulumi.decodeInput(
        map['distinctRatio'],
        pulumi.decodeNumber,
      ),
      doubleProfile: pulumi.decodeObjectInput(
        map['doubleProfile'],
        GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoDoubleFieldInfoResponse
            .fromMap,
      ),
      integerProfile: pulumi.decodeObjectInput(
        map['integerProfile'],
        GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoIntegerFieldInfoResponse
            .fromMap,
      ),
      nullRatio: pulumi.decodeInput(map['nullRatio'], pulumi.decodeNumber),
      stringProfile: pulumi.decodeObjectInput(
        map['stringProfile'],
        GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoStringFieldInfoResponse
            .fromMap,
      ),
      topNValues: pulumi.decodeInput(
        map['topNValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoTopNValueResponse
              .fromMap,
        ),
      ),
    );
  }
}
