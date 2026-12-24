// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_quota_response.dart';

/// Cognitive Services account commitment period.
class const CommitmentPeriodResponse({
  /// Commitment period commitment count.
  final pulumi.Input<int?>? count,

  /// Commitment period end date.
  required final pulumi.Input<String> endDate,

  /// Cognitive Services account commitment quota.
  required final pulumi.Input<CommitmentQuotaResponse> quota,

  /// Commitment period start date.
  required final pulumi.Input<String> startDate,

  /// Commitment period commitment tier.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'endDate': endDate,
      'quota':
          pulumi.Input.mapInputValue<
            CommitmentQuotaResponse,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'startDate': startDate,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      endDate: pulumi.decodeInput(map['endDate'], pulumi.decodeString),
      quota: pulumi.decodeObjectInput(
        map['quota'],
        CommitmentQuotaResponse.fromMap,
      ),
      startDate: pulumi.decodeInput(map['startDate'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
