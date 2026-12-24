// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'observatory_scheduled_test_test_desktop_report.dart';
import 'observatory_scheduled_test_test_mobile_report.dart';
import 'observatory_scheduled_test_test_region.dart';

class const ObservatoryScheduledTestTest({
  final pulumi.Input<String?>? date,

  /// The Lighthouse report.
  final pulumi.Input<ObservatoryScheduledTestTestDesktopReport?>? desktopReport,

  /// UUID.
  final pulumi.Input<String?>? id,

  /// The Lighthouse report.
  final pulumi.Input<ObservatoryScheduledTestTestMobileReport?>? mobileReport,

  /// A test region with a label.
  final pulumi.Input<ObservatoryScheduledTestTestRegion?>? region,

  /// The frequency of the test.
  /// Available values: "DAILY", "WEEKLY".
  final pulumi.Input<String?>? scheduleFrequency,

  /// A URL.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'date': ?date,
      'desktopReport':
          ?pulumi.Input.mapOptionalInputValue<
            ObservatoryScheduledTestTestDesktopReport,
            Map<String, dynamic>
          >(desktopReport, (value) => value.toMap()),
      'id': ?id,
      'mobileReport':
          ?pulumi.Input.mapOptionalInputValue<
            ObservatoryScheduledTestTestMobileReport,
            Map<String, dynamic>
          >(mobileReport, (value) => value.toMap()),
      'region':
          ?pulumi.Input.mapOptionalInputValue<
            ObservatoryScheduledTestTestRegion,
            Map<String, dynamic>
          >(region, (value) => value.toMap()),
      'scheduleFrequency': ?scheduleFrequency,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      date: pulumi.decodeOptionalInput(map['date'], pulumi.decodeString),
      desktopReport: pulumi.decodeOptionalObjectInput(
        map['desktopReport'],
        ObservatoryScheduledTestTestDesktopReport.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      mobileReport: pulumi.decodeOptionalObjectInput(
        map['mobileReport'],
        ObservatoryScheduledTestTestMobileReport.fromMap,
      ),
      region: pulumi.decodeOptionalObjectInput(
        map['region'],
        ObservatoryScheduledTestTestRegion.fromMap,
      ),
      scheduleFrequency: pulumi.decodeOptionalInput(
        map['scheduleFrequency'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
