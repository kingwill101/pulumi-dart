// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_period_response.dart';

/// Properties of Cognitive Services account commitment plan.
class const CommitmentPlanPropertiesResponse({
  /// AutoRenew commitment plan.
  final pulumi.Input<bool?>? autoRenew,

  /// Commitment plan guid.
  final pulumi.Input<String?>? commitmentPlanGuid,

  /// Cognitive Services account commitment period.
  final pulumi.Input<CommitmentPeriodResponse?>? current,

  /// Account hosting model.
  final pulumi.Input<String?>? hostingModel,

  /// Cognitive Services account commitment period.
  required final pulumi.Input<CommitmentPeriodResponse> last,

  /// Cognitive Services account commitment period.
  final pulumi.Input<CommitmentPeriodResponse?>? next,

  /// Commitment plan type.
  final pulumi.Input<String?>? planType,

  /// The list of ProvisioningIssue.
  required final pulumi.Input<List<String>> provisioningIssues,

  /// Gets the status of the resource at the time the operation was called.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'commitmentPlanGuid': ?commitmentPlanGuid,
      'current':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentPeriodResponse,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'hostingModel': ?hostingModel,
      'last':
          pulumi.Input.mapInputValue<
            CommitmentPeriodResponse,
            Map<String, dynamic>
          >(last, (value) => value.toMap()),
      'next':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentPeriodResponse,
            Map<String, dynamic>
          >(next, (value) => value.toMap()),
      'planType': ?planType,
      'provisioningIssues': provisioningIssues,
      'provisioningState': provisioningState,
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
        CommitmentPeriodResponse.fromMap,
      ),
      hostingModel: pulumi.decodeOptionalInput(
        map['hostingModel'],
        pulumi.decodeString,
      ),
      last: pulumi.decodeObjectInput(
        map['last'],
        CommitmentPeriodResponse.fromMap,
      ),
      next: pulumi.decodeOptionalObjectInput(
        map['next'],
        CommitmentPeriodResponse.fromMap,
      ),
      planType: pulumi.decodeOptionalInput(
        map['planType'],
        pulumi.decodeString,
      ),
      provisioningIssues: pulumi.decodeInput(
        map['provisioningIssues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
