// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_cut_response.dart';
import 'time_series_ratio_response.dart';

/// Service Level Indicators for which atomic units of service are counted directly.
class const RequestBasedSliResponse({
  /// distribution_cut is used when good_service is a count of values aggregated in a Distribution that fall into a good range. The total_service is the total count of all values aggregated in the Distribution.
  required final pulumi.Input<DistributionCutResponse> distributionCut,

  /// good_total_ratio is used when the ratio of good_service to total_service is computed from two TimeSeries.
  required final pulumi.Input<TimeSeriesRatioResponse> goodTotalRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionCut':
          pulumi.Input.mapInputValue<
            DistributionCutResponse,
            Map<String, dynamic>
          >(distributionCut, (value) => value.toMap()),
      'goodTotalRatio':
          pulumi.Input.mapInputValue<
            TimeSeriesRatioResponse,
            Map<String, dynamic>
          >(goodTotalRatio, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionCut: pulumi.decodeObjectInput(
        map['distributionCut'],
        DistributionCutResponse.fromMap,
      ),
      goodTotalRatio: pulumi.decodeObjectInput(
        map['goodTotalRatio'],
        TimeSeriesRatioResponse.fromMap,
      ),
    );
  }
}
