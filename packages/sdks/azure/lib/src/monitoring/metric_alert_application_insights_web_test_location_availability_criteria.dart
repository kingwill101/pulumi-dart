// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria({
  /// The ID of the Application Insights Resource.
  required final pulumi.Input<String> componentId,

  /// The number of failed locations.
  required final pulumi.Input<int> failedLocationCount,

  /// The ID of the Application Insights Web Test.
  required final pulumi.Input<String> webTestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': componentId,
      'failedLocationCount': failedLocationCount,
      'webTestId': webTestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
      failedLocationCount: pulumi.decodeInput(
        map['failedLocationCount'],
        pulumi.decodeInt,
      ),
      webTestId: pulumi.decodeInput(map['webTestId'], pulumi.decodeString),
    );
  }
}
