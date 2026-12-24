// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_claim_spec_selector_match_expressions_response.dart';

/// VolumeClaimSpecSelector properties
class const VolumeClaimSpecSelectorResponse({
  /// MatchExpressions is a list of label selector requirements. The requirements are ANDed.
  final pulumi.Input<List<VolumeClaimSpecSelectorMatchExpressionsResponse>?>?
  matchExpressions,

  /// MatchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
  final pulumi.Input<Map<String, String>?>? matchLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeClaimSpecSelectorMatchExpressionsResponse>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeClaimSpecSelectorMatchExpressionsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchLabels': ?matchLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchExpressions: pulumi.decodeOptionalInput(
        map['matchExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeClaimSpecSelectorMatchExpressionsResponse.fromMap,
        ),
      ),
      matchLabels: pulumi.decodeOptionalInput(
        map['matchLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
