// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_sli.dart';
import 'request_based_sli.dart';

/// A PerformanceThreshold is used when each window is good when that window has a sufficiently high performance.
class const PerformanceThreshold({
  /// BasicSli to evaluate to judge window quality.
  final pulumi.Input<BasicSli?>? basicSliPerformance,

  /// RequestBasedSli to evaluate to judge window quality.
  final pulumi.Input<RequestBasedSli?>? performance,

  /// If window performance &gt;= threshold, the window is counted as good.
  final pulumi.Input<double?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicSliPerformance':
          ?pulumi.Input.mapOptionalInputValue<BasicSli, Map<String, dynamic>>(
            basicSliPerformance,
            (value) => value.toMap(),
          ),
      'performance':
          ?pulumi.Input.mapOptionalInputValue<
            RequestBasedSli,
            Map<String, dynamic>
          >(performance, (value) => value.toMap()),
      'threshold': ?threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicSliPerformance: pulumi.decodeOptionalObjectInput(
        map['basicSliPerformance'],
        BasicSli.fromMap,
      ),
      performance: pulumi.decodeOptionalObjectInput(
        map['performance'],
        RequestBasedSli.fromMap,
      ),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
