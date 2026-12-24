// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data model of AKS Assessment Details.
class const AKSAssessmentDetailsResponse({
  /// Gets Confidence score.
  required final pulumi.Input<double> confidenceRatingInPercentage,

  /// Gets date and time when assessment was created.
  required final pulumi.Input<String> createdTimestamp,

  /// Gets the number of machines.
  required final pulumi.Input<int> machineCount,

  /// Gets last time when rates were queried.
  required final pulumi.Input<String> pricesTimestamp,

  /// Gets assessment status.
  required final pulumi.Input<String> status,

  /// Gets the total monthly cost.
  required final pulumi.Input<double> totalMonthlyCost,

  /// Gets date and time when assessment was last updated.
  required final pulumi.Input<String> updatedTimestamp,

  /// Gets the number of web apps.
  required final pulumi.Input<int> webAppCount,

  /// Gets the number of web servers.
  required final pulumi.Input<int> webServerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceRatingInPercentage': confidenceRatingInPercentage,
      'createdTimestamp': createdTimestamp,
      'machineCount': machineCount,
      'pricesTimestamp': pricesTimestamp,
      'status': status,
      'totalMonthlyCost': totalMonthlyCost,
      'updatedTimestamp': updatedTimestamp,
      'webAppCount': webAppCount,
      'webServerCount': webServerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceRatingInPercentage: pulumi.decodeInput(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      machineCount: pulumi.decodeInput(map['machineCount'], pulumi.decodeInt),
      pricesTimestamp: pulumi.decodeInput(
        map['pricesTimestamp'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      totalMonthlyCost: pulumi.decodeInput(
        map['totalMonthlyCost'],
        pulumi.decodeNumber,
      ),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
      webAppCount: pulumi.decodeInput(map['webAppCount'], pulumi.decodeInt),
      webServerCount: pulumi.decodeInput(
        map['webServerCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
