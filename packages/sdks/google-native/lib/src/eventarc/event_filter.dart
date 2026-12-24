// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filters events based on exact matches on the CloudEvents attributes.
class const EventFilter({
  /// The name of a CloudEvents attribute. Currently, only a subset of attributes are supported for filtering. You can [retrieve a specific provider's supported event types](/eventarc/docs/list-providers#describe-provider). All triggers MUST provide a filter for the 'type' attribute.
  required final pulumi.Input<String> attribute,

  /// Optional. The operator used for matching the events with the value of the filter. If not specified, only events that have an exact key-value pair specified in the filter are matched. The allowed values are `path_pattern` and `match-path-pattern`. `path_pattern` is only allowed for GCFv1 triggers.
  final pulumi.Input<String?>? operator,

  /// The value for the attribute.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attribute': attribute,
      'operator': ?operator,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
