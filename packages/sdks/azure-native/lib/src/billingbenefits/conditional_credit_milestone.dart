// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'award.dart';
import 'price.dart';

/// Milestone definition within a conditional credit
class const ConditionalCreditMilestone({
  /// Award details for this milestone (only present for primary conditional credits)
  final pulumi.Input<Award?>? award,

  /// End date for this milestone
  final pulumi.Input<String?>? endAt,

  /// Unique identifier for the milestone
  final pulumi.Input<String?>? milestoneId,

  /// Display name for the milestone
  final pulumi.Input<String?>? name,

  /// Spend target for this milestone
  final pulumi.Input<Price?>? spendTarget,

  /// Current status of the milestone
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'award': ?pulumi.Input.mapOptionalInputValue<Award, Map<String, dynamic>>(
        award,
        (value) => value.toMap(),
      ),
      'endAt': ?endAt,
      'milestoneId': ?milestoneId,
      'name': ?name,
      'spendTarget':
          ?pulumi.Input.mapOptionalInputValue<Price, Map<String, dynamic>>(
            spendTarget,
            (value) => value.toMap(),
          ),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      award: pulumi.decodeOptionalObjectInput(map['award'], Award.fromMap),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      milestoneId: pulumi.decodeOptionalInput(
        map['milestoneId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      spendTarget: pulumi.decodeOptionalObjectInput(
        map['spendTarget'],
        Price.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
