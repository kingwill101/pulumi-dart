// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_period.dart';

/// Properties of Cognitive Services account commitment plan.
class const CommitmentPlanProperties({
  /// AutoRenew commitment plan.
  final pulumi.Input<bool?>? autoRenew,

  /// Commitment plan guid.
  final pulumi.Input<String?>? commitmentPlanGuid,

  /// Cognitive Services account commitment period.
  final pulumi.Input<CommitmentPeriod?>? current,

  /// Account hosting model.
  final pulumi.Input<dynamic>? hostingModel,

  /// Cognitive Services account commitment period.
  final pulumi.Input<CommitmentPeriod?>? next,

  /// Commitment plan type.
  final pulumi.Input<String?>? planType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'commitmentPlanGuid': ?commitmentPlanGuid,
      'current':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentPeriod,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'hostingModel': ?hostingModel,
      'next':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentPeriod,
            Map<String, dynamic>
          >(next, (value) => value.toMap()),
      'planType': ?planType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      commitmentPlanGuid: pulumi.decodeOptionalInput(
        map['commitmentPlanGuid'],
        pulumi.decodeString,
      ),
      current: pulumi.decodeOptionalObjectInput(
        map['current'],
        CommitmentPeriod.fromMap,
      ),
      hostingModel: pulumi.decodeOptionalInput(
        map['hostingModel'],
        (value) => value,
      ),
      next: pulumi.decodeOptionalObjectInput(
        map['next'],
        CommitmentPeriod.fromMap,
      ),
      planType: pulumi.decodeOptionalInput(
        map['planType'],
        pulumi.decodeString,
      ),
    );
  }
}
