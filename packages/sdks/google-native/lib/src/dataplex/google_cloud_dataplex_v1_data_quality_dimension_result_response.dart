// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_dimension_response.dart';

/// DataQualityDimensionResult provides a more detailed, per-dimension view of the results.
class const GoogleCloudDataplexV1DataQualityDimensionResultResponse({
  /// The dimension config specified in the DataQualitySpec, as is.
  required final pulumi.Input<GoogleCloudDataplexV1DataQualityDimensionResponse>
  dimension,

  /// Whether the dimension passed or failed.
  required final pulumi.Input<bool> passed,

  /// The dimension-level data quality score for this data scan job if and only if the 'dimension' field is set.The score ranges between 0, 100 (up to two decimal points).
  required final pulumi.Input<double> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimension':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityDimensionResponse,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'passed': passed,
      'score': score,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimension: pulumi.decodeObjectInput(
        map['dimension'],
        GoogleCloudDataplexV1DataQualityDimensionResponse.fromMap,
      ),
      passed: pulumi.decodeInput(map['passed'], pulumi.decodeBool),
      score: pulumi.decodeInput(map['score'], pulumi.decodeNumber),
    );
  }
}
