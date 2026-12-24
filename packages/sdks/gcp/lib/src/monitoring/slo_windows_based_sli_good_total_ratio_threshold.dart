// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slo_windows_based_sli_good_total_ratio_threshold_basic_sli_performance.dart';
import 'slo_windows_based_sli_good_total_ratio_threshold_performance.dart';

class const SloWindowsBasedSliGoodTotalRatioThreshold({
  /// Basic SLI to evaluate to judge window quality.
  /// Structure is documented below.
  final pulumi.Input<
    SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformance?
  >?
  basicSliPerformance,

  /// Request-based SLI to evaluate to judge window quality.
  /// Structure is documented below.
  final pulumi.Input<SloWindowsBasedSliGoodTotalRatioThresholdPerformance?>?
  performance,

  /// If window performance &gt;= threshold, the window is counted
  /// as good.
  final pulumi.Input<double?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicSliPerformance':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformance,
            Map<String, dynamic>
          >(basicSliPerformance, (value) => value.toMap()),
      'performance':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliGoodTotalRatioThresholdPerformance,
            Map<String, dynamic>
          >(performance, (value) => value.toMap()),
      'threshold': ?threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicSliPerformance: pulumi.decodeOptionalObjectInput(
        map['basicSliPerformance'],
        SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformance.fromMap,
      ),
      performance: pulumi.decodeOptionalObjectInput(
        map['performance'],
        SloWindowsBasedSliGoodTotalRatioThresholdPerformance.fromMap,
      ),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
