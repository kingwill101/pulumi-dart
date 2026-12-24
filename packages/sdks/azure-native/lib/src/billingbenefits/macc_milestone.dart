// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_shortfall_suppress_reason.dart';
import 'price.dart';
import 'shortfall.dart';

/// MACC milestone represents interim targets within the period of MACC.
class const MaccMilestone({
  /// Setting this to 'Enable' enables automatic shortfall invoicing when milestone commitment is not met.
  final pulumi.Input<dynamic>? automaticShortfall,

  /// Optional field to record suppression reason for automatic shortfall.
  final pulumi.Input<AutomaticShortfallSuppressReason?>?
  automaticShortfallSuppressReason,

  /// Commitment associated with this milestone.
  final pulumi.Input<Price?>? commitment,

  /// End date time for the milestone. Timestamp must be in the ISO date format YYYY-MM-DDT23:59:59Z.
  final pulumi.Input<String?>? endAt,

  /// Globally unique identifier for the milestone. Format: {guid}
  final pulumi.Input<String?>? milestoneId,

  /// Details of the shortfall associated with this milestone.
  final pulumi.Input<Shortfall?>? shortfall,

  /// Represents the current status of the Milestone.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticShortfall': ?automaticShortfall,
      'automaticShortfallSuppressReason':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticShortfallSuppressReason,
            Map<String, dynamic>
          >(automaticShortfallSuppressReason, (value) => value.toMap()),
      'commitment':
          ?pulumi.Input.mapOptionalInputValue<Price, Map<String, dynamic>>(
            commitment,
            (value) => value.toMap(),
          ),
      'endAt': ?endAt,
      'milestoneId': ?milestoneId,
      'shortfall':
          ?pulumi.Input.mapOptionalInputValue<Shortfall, Map<String, dynamic>>(
            shortfall,
            (value) => value.toMap(),
          ),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticShortfall: pulumi.decodeOptionalInput(
        map['automaticShortfall'],
        (value) => value,
      ),
      automaticShortfallSuppressReason: pulumi.decodeOptionalObjectInput(
        map['automaticShortfallSuppressReason'],
        AutomaticShortfallSuppressReason.fromMap,
      ),
      commitment: pulumi.decodeOptionalObjectInput(
        map['commitment'],
        Price.fromMap,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      milestoneId: pulumi.decodeOptionalInput(
        map['milestoneId'],
        pulumi.decodeString,
      ),
      shortfall: pulumi.decodeOptionalObjectInput(
        map['shortfall'],
        Shortfall.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
