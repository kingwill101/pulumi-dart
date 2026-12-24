// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label_selector_requirement_load_balancer_response.dart';

/// A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
class const LabelSelectorLoadBalancerResponse({
  /// matchExpressions is a list of label selector requirements. The requirements are ANDed.
  final pulumi.Input<List<LabelSelectorRequirementLoadBalancerResponse>?>?
  matchExpressions,

  /// matchLabels is an array of {key=value} pairs. A single {key=value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is `key`, the operator is `In`, and the values array contains only `value`. The requirements are ANDed.
  final pulumi.Input<List<String>?>? matchLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LabelSelectorRequirementLoadBalancerResponse>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  LabelSelectorRequirementLoadBalancerResponse,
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
          LabelSelectorRequirementLoadBalancerResponse.fromMap,
        ),
      ),
      matchLabels: pulumi.decodeOptionalInput(
        map['matchLabels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
