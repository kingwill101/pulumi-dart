// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionThresholdForecastOptions({
  /// The length of time into the future to forecast
  /// whether a timeseries will violate the threshold.
  /// If the predicted value is found to violate the
  /// threshold, and the violation is observed in all
  /// forecasts made for the Configured `duration`,
  /// then the timeseries is considered to be failing.
  required final pulumi.Input<String> forecastHorizon,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'forecastHorizon': forecastHorizon};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forecastHorizon: pulumi.decodeInput(
        map['forecastHorizon'],
        pulumi.decodeString,
      ),
    );
  }
}
