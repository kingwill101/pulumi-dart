// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the metric alert rule criteria for a web test resource.
class const WebtestLocationAvailabilityCriteriaResponse({
  /// The Application Insights resource Id.
  required final pulumi.Input<String> componentId,

  /// The number of failed locations.
  required final pulumi.Input<double> failedLocationCount,

  /// specifies the type of the alert criteria.
  /// Expected value is 'Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria'.
  required final pulumi.Input<String> odataType,

  /// The Application Insights web test Id.
  required final pulumi.Input<String> webTestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': componentId,
      'failedLocationCount': failedLocationCount,
      'odataType': odataType,
      'webTestId': webTestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
      failedLocationCount: pulumi.decodeInput(
        map['failedLocationCount'],
        pulumi.decodeNumber,
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
      webTestId: pulumi.decodeInput(map['webTestId'], pulumi.decodeString),
    );
  }
}
