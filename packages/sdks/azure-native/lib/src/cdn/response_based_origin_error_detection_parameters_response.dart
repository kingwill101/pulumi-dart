// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_error_range_parameters_response.dart';

/// The JSON object that contains the properties to determine origin health using real requests/responses.
class const ResponseBasedOriginErrorDetectionParametersResponse({
  /// The list of Http status code ranges that are considered as server errors for origin and it is marked as unhealthy.
  final pulumi.Input<List<HttpErrorRangeParametersResponse>?>? httpErrorRanges,

  /// Type of response errors for real user requests for which origin will be deemed unhealthy
  final pulumi.Input<String?>? responseBasedDetectedErrorTypes,

  /// The percentage of failed requests in the sample where failover should trigger.
  final pulumi.Input<int?>? responseBasedFailoverThresholdPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpErrorRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpErrorRangeParametersResponse>,
            List<Map<String, dynamic>>
          >(
            httpErrorRanges,
            (value) =>
                pulumi.Input.encodeList<
                  HttpErrorRangeParametersResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseBasedDetectedErrorTypes': ?responseBasedDetectedErrorTypes,
      'responseBasedFailoverThresholdPercentage':
          ?responseBasedFailoverThresholdPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpErrorRanges: pulumi.decodeOptionalInput(
        map['httpErrorRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpErrorRangeParametersResponse.fromMap,
        ),
      ),
      responseBasedDetectedErrorTypes: pulumi.decodeOptionalInput(
        map['responseBasedDetectedErrorTypes'],
        pulumi.decodeString,
      ),
      responseBasedFailoverThresholdPercentage: pulumi.decodeOptionalInput(
        map['responseBasedFailoverThresholdPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
