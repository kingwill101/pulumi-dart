// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionEventTriggerEventFilter({
  /// 'Required. The name of a CloudEvents attribute.
  /// Currently, only a subset of attributes are supported for filtering. Use the `gcloud eventarc providers describe` command to learn more about events and their attributes.
  /// Do not filter for the 'type' attribute here, as this is already achieved by the resource's `eventType` attribute.
  required final pulumi.Input<String> attribute,

  /// Optional. The operator used for matching the events with the value of
  /// the filter. If not specified, only events that have an exact key-value
  /// pair specified in the filter are matched.
  /// The only allowed value is `match-path-pattern`.
  /// [See documentation on path patterns here](https://cloud.google.com/eventarc/docs/path-patterns)'
  final pulumi.Input<String?>? operator,

  /// Required. The value for the attribute.
  /// If the operator field is set as `match-path-pattern`, this value can be a path pattern instead of an exact value.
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
