// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_shortfall_suppress_reason_response.dart';
import 'price_response.dart';
import 'shortfall_response.dart';

/// MACC milestone represents interim targets within the period of MACC.
class const MaccMilestoneResponse({
  /// Setting this to 'Enable' enables automatic shortfall invoicing when milestone commitment is not met.
  final pulumi.Input<String?>? automaticShortfall,

  /// Optional field to record suppression reason for automatic shortfall.
  final pulumi.Input<AutomaticShortfallSuppressReasonResponse?>?
  automaticShortfallSuppressReason,

  /// Commitment associated with this milestone.
  final pulumi.Input<PriceResponse?>? commitment,

  /// End date time for the milestone. Timestamp must be in the ISO date format YYYY-MM-DDT23:59:59Z.
  final pulumi.Input<String?>? endAt,

  /// Globally unique identifier for the milestone. Format: {guid}
  final pulumi.Input<String?>? milestoneId,

  /// Details of the shortfall associated with this milestone.
  final pulumi.Input<ShortfallResponse?>? shortfall,

  /// Represents the current status of the Milestone.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticShortfall': ?automaticShortfall,
      'automaticShortfallSuppressReason':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticShortfallSuppressReasonResponse,
            Map<String, dynamic>
          >(automaticShortfallSuppressReason, (value) => value.toMap()),
      'commitment':
          ?pulumi.Input.mapOptionalInputValue<
            PriceResponse,
            Map<String, dynamic>
          >(commitment, (value) => value.toMap()),
      'endAt': ?endAt,
      'milestoneId': ?milestoneId,
      'shortfall':
          ?pulumi.Input.mapOptionalInputValue<
            ShortfallResponse,
            Map<String, dynamic>
          >(shortfall, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticShortfall: pulumi.decodeOptionalInput(
        map['automaticShortfall'],
        pulumi.decodeString,
      ),
      automaticShortfallSuppressReason: pulumi.decodeOptionalObjectInput(
        map['automaticShortfallSuppressReason'],
        AutomaticShortfallSuppressReasonResponse.fromMap,
      ),
      commitment: pulumi.decodeOptionalObjectInput(
        map['commitment'],
        PriceResponse.fromMap,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      milestoneId: pulumi.decodeOptionalInput(
        map['milestoneId'],
        pulumi.decodeString,
      ),
      shortfall: pulumi.decodeOptionalObjectInput(
        map['shortfall'],
        ShortfallResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
