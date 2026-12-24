// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_input_source_resource_configuration_eks_label_selector_match_expression.dart';

class const V2InputSourceResourceConfigurationEksLabelSelector({
  /// Label requirements that an object must satisfy. Every requirement must match. See `matchExpressions` Block below.
  final pulumi.Input<
    List<V2InputSourceResourceConfigurationEksLabelSelectorMatchExpression>?
  >?
  matchExpressions,

  /// Label key-value pairs that an object must have, up to 20. Every pair must match.
  final pulumi.Input<Map<String, String>?>? matchLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2InputSourceResourceConfigurationEksLabelSelectorMatchExpression
            >,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  V2InputSourceResourceConfigurationEksLabelSelectorMatchExpression,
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
          V2InputSourceResourceConfigurationEksLabelSelectorMatchExpression
              .fromMap,
        ),
      ),
      matchLabels: pulumi.decodeOptionalInput(
        map['matchLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
