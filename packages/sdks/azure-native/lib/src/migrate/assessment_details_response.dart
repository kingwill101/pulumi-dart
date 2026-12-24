// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Assessment details class.
class const AssessmentDetailsResponse({
  /// Confidence Rating in Percentage.
  required final pulumi.Input<double> confidenceRatingInPercentage,

  /// Date and Time when assessment was created.
  required final pulumi.Input<String> createdTimestamp,

  /// Last time when rates were queried.
  required final pulumi.Input<String> pricesTimestamp,

  /// Whether assessment is in valid state and all machines have been assessed.
  required final pulumi.Input<String> status,

  /// Date and Time when assessment was last updated.
  required final pulumi.Input<String> updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceRatingInPercentage': confidenceRatingInPercentage,
      'createdTimestamp': createdTimestamp,
      'pricesTimestamp': pricesTimestamp,
      'status': status,
      'updatedTimestamp': updatedTimestamp,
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
      pricesTimestamp: pulumi.decodeInput(
        map['pricesTimestamp'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
