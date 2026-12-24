// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The commitment plan association.
class const CommitmentPlanAssociationResponse({
  /// The Azure resource id of the commitment plan.
  final pulumi.Input<String?>? commitmentPlanId,

  /// The location of of the commitment plan.
  final pulumi.Input<String?>? commitmentPlanLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentPlanId': ?commitmentPlanId,
      'commitmentPlanLocation': ?commitmentPlanLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentPlanId: pulumi.decodeOptionalInput(
        map['commitmentPlanId'],
        pulumi.decodeString,
      ),
      commitmentPlanLocation: pulumi.decodeOptionalInput(
        map['commitmentPlanLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
