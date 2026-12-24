// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'award_response.dart';
import 'price_response.dart';

/// Milestone definition for contributor conditional credit (excludes award details)
class const ContributorConditionalCreditMilestoneResponse({
  /// Award details for this milestone (only present for primary conditional credits)
  final pulumi.Input<AwardResponse?>? award,

  /// End date for this milestone
  final pulumi.Input<String?>? endAt,

  /// Unique identifier for the milestone
  final pulumi.Input<String?>? milestoneId,

  /// Display name for the milestone
  final pulumi.Input<String?>? name,

  /// Spend target for this milestone
  final pulumi.Input<PriceResponse?>? spendTarget,

  /// Current status of the milestone
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'award':
          ?pulumi.Input.mapOptionalInputValue<
            AwardResponse,
            Map<String, dynamic>
          >(award, (value) => value.toMap()),
      'endAt': ?endAt,
      'milestoneId': ?milestoneId,
      'name': ?name,
      'spendTarget':
          ?pulumi.Input.mapOptionalInputValue<
            PriceResponse,
            Map<String, dynamic>
          >(spendTarget, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      award: pulumi.decodeOptionalObjectInput(
        map['award'],
        AwardResponse.fromMap,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      milestoneId: pulumi.decodeOptionalInput(
        map['milestoneId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      spendTarget: pulumi.decodeOptionalObjectInput(
        map['spendTarget'],
        PriceResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
