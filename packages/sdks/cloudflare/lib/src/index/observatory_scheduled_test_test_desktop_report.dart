// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'observatory_scheduled_test_test_desktop_report_error.dart';

class const ObservatoryScheduledTestTestDesktopReport({
  /// Cumulative Layout Shift.
  final pulumi.Input<double?>? cls,

  /// The type of device.
  /// Available values: "DESKTOP", "MOBILE".
  final pulumi.Input<String?>? deviceType,
  final pulumi.Input<ObservatoryScheduledTestTestDesktopReportError?>? error,

  /// First Contentful Paint.
  final pulumi.Input<double?>? fcp,

  /// The URL to the full Lighthouse JSON report.
  final pulumi.Input<String?>? jsonReportUrl,

  /// Largest Contentful Paint.
  final pulumi.Input<double?>? lcp,

  /// The Lighthouse performance score.
  final pulumi.Input<double?>? performanceScore,

  /// Speed Index.
  final pulumi.Input<double?>? si,

  /// The state of the Lighthouse report.
  /// Available values: "RUNNING", "COMPLETE", "FAILED".
  final pulumi.Input<String?>? state,

  /// Total Blocking Time.
  final pulumi.Input<double?>? tbt,

  /// Time To First Byte.
  final pulumi.Input<double?>? ttfb,

  /// Time To Interactive.
  final pulumi.Input<double?>? tti,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cls': ?cls,
      'deviceType': ?deviceType,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ObservatoryScheduledTestTestDesktopReportError,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'fcp': ?fcp,
      'jsonReportUrl': ?jsonReportUrl,
      'lcp': ?lcp,
      'performanceScore': ?performanceScore,
      'si': ?si,
      'state': ?state,
      'tbt': ?tbt,
      'ttfb': ?ttfb,
      'tti': ?tti,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cls: pulumi.decodeOptionalInput(map['cls'], pulumi.decodeNumber),
      deviceType: pulumi.decodeOptionalInput(
        map['deviceType'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ObservatoryScheduledTestTestDesktopReportError.fromMap,
      ),
      fcp: pulumi.decodeOptionalInput(map['fcp'], pulumi.decodeNumber),
      jsonReportUrl: pulumi.decodeOptionalInput(
        map['jsonReportUrl'],
        pulumi.decodeString,
      ),
      lcp: pulumi.decodeOptionalInput(map['lcp'], pulumi.decodeNumber),
      performanceScore: pulumi.decodeOptionalInput(
        map['performanceScore'],
        pulumi.decodeNumber,
      ),
      si: pulumi.decodeOptionalInput(map['si'], pulumi.decodeNumber),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tbt: pulumi.decodeOptionalInput(map['tbt'], pulumi.decodeNumber),
      ttfb: pulumi.decodeOptionalInput(map['ttfb'], pulumi.decodeNumber),
      tti: pulumi.decodeOptionalInput(map['tti'], pulumi.decodeNumber),
    );
  }
}
