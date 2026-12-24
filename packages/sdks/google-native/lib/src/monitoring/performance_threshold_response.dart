// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_sli_response.dart';
import 'request_based_sli_response.dart';

/// A PerformanceThreshold is used when each window is good when that window has a sufficiently high performance.
class const PerformanceThresholdResponse({
  /// BasicSli to evaluate to judge window quality.
  required final pulumi.Input<BasicSliResponse> basicSliPerformance,

  /// RequestBasedSli to evaluate to judge window quality.
  required final pulumi.Input<RequestBasedSliResponse> performance,

  /// If window performance &gt;= threshold, the window is counted as good.
  required final pulumi.Input<double> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicSliPerformance':
          pulumi.Input.mapInputValue<BasicSliResponse, Map<String, dynamic>>(
            basicSliPerformance,
            (value) => value.toMap(),
          ),
      'performance':
          pulumi.Input.mapInputValue<
            RequestBasedSliResponse,
            Map<String, dynamic>
          >(performance, (value) => value.toMap()),
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicSliPerformance: pulumi.decodeObjectInput(
        map['basicSliPerformance'],
        BasicSliResponse.fromMap,
      ),
      performance: pulumi.decodeObjectInput(
        map['performance'],
        RequestBasedSliResponse.fromMap,
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
    );
  }
}
