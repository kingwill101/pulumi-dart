// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_perf_sample_series_perf_metric_type.dart';
import 'basic_perf_sample_series_perf_unit.dart';
import 'basic_perf_sample_series_sample_series_label.dart';

/// Encapsulates the metadata for basic sample series represented by a line chart
class const BasicPerfSampleSeries({
  final pulumi.Input<BasicPerfSampleSeriesPerfMetricType?>? perfMetricType,
  final pulumi.Input<BasicPerfSampleSeriesPerfUnit?>? perfUnit,
  final pulumi.Input<BasicPerfSampleSeriesSampleSeriesLabel?>?
  sampleSeriesLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'perfMetricType':
          ?pulumi.Input.mapOptionalInputValue<
            BasicPerfSampleSeriesPerfMetricType,
            String
          >(perfMetricType, (value) => value.wireValue),
      'perfUnit':
          ?pulumi.Input.mapOptionalInputValue<
            BasicPerfSampleSeriesPerfUnit,
            String
          >(perfUnit, (value) => value.wireValue),
      'sampleSeriesLabel':
          ?pulumi.Input.mapOptionalInputValue<
            BasicPerfSampleSeriesSampleSeriesLabel,
            String
          >(sampleSeriesLabel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      perfMetricType: pulumi.decodeEnumOptionalInput(
        map['perfMetricType'],
        BasicPerfSampleSeriesPerfMetricType.fromValue,
      ),
      perfUnit: pulumi.decodeEnumOptionalInput(
        map['perfUnit'],
        BasicPerfSampleSeriesPerfUnit.fromValue,
      ),
      sampleSeriesLabel: pulumi.decodeEnumOptionalInput(
        map['sampleSeriesLabel'],
        BasicPerfSampleSeriesSampleSeriesLabel.fromValue,
      ),
    );
  }
}
