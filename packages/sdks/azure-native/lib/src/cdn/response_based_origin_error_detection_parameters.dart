// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_error_range_parameters.dart';
import 'response_based_detected_error_types.dart';

/// The JSON object that contains the properties to determine origin health using real requests/responses.
class const ResponseBasedOriginErrorDetectionParameters({
  /// The list of Http status code ranges that are considered as server errors for origin and it is marked as unhealthy.
  final pulumi.Input<List<HttpErrorRangeParameters>?>? httpErrorRanges,

  /// Type of response errors for real user requests for which origin will be deemed unhealthy
  final pulumi.Input<ResponseBasedDetectedErrorTypes?>?
  responseBasedDetectedErrorTypes,

  /// The percentage of failed requests in the sample where failover should trigger.
  final pulumi.Input<int?>? responseBasedFailoverThresholdPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpErrorRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpErrorRangeParameters>,
            List<Map<String, dynamic>>
          >(
            httpErrorRanges,
            (value) =>
                pulumi.Input.encodeList<
                  HttpErrorRangeParameters,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseBasedDetectedErrorTypes':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseBasedDetectedErrorTypes,
            String
          >(responseBasedDetectedErrorTypes, (value) => value.wireValue),
      'responseBasedFailoverThresholdPercentage':
          ?responseBasedFailoverThresholdPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpErrorRanges: pulumi.decodeOptionalInput(
        map['httpErrorRanges'],
        (value) =>
            pulumi.decodeObjectList(value, HttpErrorRangeParameters.fromMap),
      ),
      responseBasedDetectedErrorTypes: pulumi.decodeEnumOptionalInput(
        map['responseBasedDetectedErrorTypes'],
        ResponseBasedDetectedErrorTypes.fromValue,
      ),
      responseBasedFailoverThresholdPercentage: pulumi.decodeOptionalInput(
        map['responseBasedFailoverThresholdPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
