// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides details for how an evaluation job sends email alerts based on the results of a run.
class const GoogleCloudDatalabelingV1beta1EvaluationJobAlertConfigResponse({
  /// An email address to send alerts to.
  required final pulumi.Input<String> email,

  /// A number between 0 and 1 that describes a minimum mean average precision threshold. When the evaluation job runs, if it calculates that your model version's predictions from the recent interval have meanAveragePrecision below this threshold, then it sends an alert to your specified email.
  required final pulumi.Input<double> minAcceptableMeanAveragePrecision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'minAcceptableMeanAveragePrecision': minAcceptableMeanAveragePrecision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      minAcceptableMeanAveragePrecision: pulumi.decodeInput(
        map['minAcceptableMeanAveragePrecision'],
        pulumi.decodeNumber,
      ),
    );
  }
}
