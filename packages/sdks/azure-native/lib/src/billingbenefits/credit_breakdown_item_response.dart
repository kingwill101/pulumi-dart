// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_response.dart';
import 'credit_dimension_response.dart';

/// Credit breakdown item representing a milestone, line-item, or no-charge service
class const CreditBreakdownItemResponse({
  /// Allocation details including currency and amount for this breakdown item
  final pulumi.Input<CommitmentResponse?>? allocation,

  /// Key-value pairs for additional parameters and metadata
  final pulumi.Input<List<CreditDimensionResponse>?>? dimensions,

  /// End DateTime in UTC.
  final pulumi.Input<String?>? endAt,

  /// Start DateTime.
  final pulumi.Input<String?>? startAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocation':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentResponse,
            Map<String, dynamic>
          >(allocation, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CreditDimensionResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  CreditDimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endAt': ?endAt,
      'startAt': ?startAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocation: pulumi.decodeOptionalObjectInput(
        map['allocation'],
        CommitmentResponse.fromMap,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) =>
            pulumi.decodeObjectList(value, CreditDimensionResponse.fromMap),
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
    );
  }
}
