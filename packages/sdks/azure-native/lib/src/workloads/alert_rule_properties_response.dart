// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_query_parameter_response.dart';

/// Describes the properties of an alert.
class const AlertRulePropertiesResponse({
  /// Action Group resource Ids to invoke when the alert fires
  final pulumi.Input<List<String>?>? actionGroups,

  /// The alert query parameters.
  final pulumi.Input<List<AlertQueryParameterResponse>?>? alertQueryParameters,

  /// The value that indicates whether the alert should be automatically resolved or not. The default is Disable.
  final pulumi.Input<String?>? autoMitigate,

  /// Evaluation of metric on a particular column.
  final pulumi.Input<String?>? dimension,

  /// How often the scheduled query rule is evaluated.
  final pulumi.Input<int?>? evaluationFrequency,

  /// The operator for failing periods.
  final pulumi.Input<String?>? failingPeriodsOperator,

  /// The number of failing periods to trigger an alert.
  final pulumi.Input<int?>? failingPeriodsToAlert,

  /// Mute actions for the chosen period of time after the alert is fired.
  final pulumi.Input<int?>? muteActionsDuration,

  /// Severity of the alert. Should be an integer between [0-4]. Value of 0 is severest.
  final pulumi.Input<int?>? severity,

  /// Indicates whether the alert is in an enabled state.
  final pulumi.Input<String?>? status,

  /// The threshold of the alert.
  final pulumi.Input<int?>? threshold,

  /// The threshold operator of the alert.
  final pulumi.Input<String?>? thresholdOperator,

  /// The period of time on which the Alert query will be executed.
  final pulumi.Input<int?>? windowSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups': ?actionGroups,
      'alertQueryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertQueryParameterResponse>,
            List<Map<String, dynamic>>
          >(
            alertQueryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AlertQueryParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoMitigate': ?autoMitigate,
      'dimension': ?dimension,
      'evaluationFrequency': ?evaluationFrequency,
      'failingPeriodsOperator': ?failingPeriodsOperator,
      'failingPeriodsToAlert': ?failingPeriodsToAlert,
      'muteActionsDuration': ?muteActionsDuration,
      'severity': ?severity,
      'status': ?status,
      'threshold': ?threshold,
      'thresholdOperator': ?thresholdOperator,
      'windowSize': ?windowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeOptionalInput(
        map['actionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertQueryParameters: pulumi.decodeOptionalInput(
        map['alertQueryParameters'],
        (value) =>
            pulumi.decodeObjectList(value, AlertQueryParameterResponse.fromMap),
      ),
      autoMitigate: pulumi.decodeOptionalInput(
        map['autoMitigate'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeOptionalInput(
        map['dimension'],
        pulumi.decodeString,
      ),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeInt,
      ),
      failingPeriodsOperator: pulumi.decodeOptionalInput(
        map['failingPeriodsOperator'],
        pulumi.decodeString,
      ),
      failingPeriodsToAlert: pulumi.decodeOptionalInput(
        map['failingPeriodsToAlert'],
        pulumi.decodeInt,
      ),
      muteActionsDuration: pulumi.decodeOptionalInput(
        map['muteActionsDuration'],
        pulumi.decodeInt,
      ),
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      threshold: pulumi.decodeOptionalInput(map['threshold'], pulumi.decodeInt),
      thresholdOperator: pulumi.decodeOptionalInput(
        map['thresholdOperator'],
        pulumi.decodeString,
      ),
      windowSize: pulumi.decodeOptionalInput(
        map['windowSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
