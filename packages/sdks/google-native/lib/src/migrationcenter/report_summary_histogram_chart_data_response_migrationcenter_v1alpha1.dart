// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_histogram_chart_data_bucket_response_migrationcenter_v1alpha1.dart';

/// A Histogram Chart shows a distribution of values into buckets, showing a count of values which fall into a bucket.
class const ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1({
  /// Buckets in the histogram. There will be `n+1` buckets matching `n` lower bounds in the request. The first bucket will be from -infinity to the first bound. Subsequent buckets will be between one bound and the next. The final bucket will be from the final bound to infinity.
  required final pulumi.Input<
    List<ReportSummaryHistogramChartDataBucketResponseMigrationcenterV1alpha1>
  >
  buckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buckets':
          pulumi.Input.mapInputValue<
            List<
              ReportSummaryHistogramChartDataBucketResponseMigrationcenterV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            buckets,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryHistogramChartDataBucketResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buckets: pulumi.decodeInput(
        map['buckets'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryHistogramChartDataBucketResponseMigrationcenterV1alpha1
              .fromMap,
        ),
      ),
    );
  }
}
