// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountRaiPolicyContentFilter({
  /// Whether the filter should block content. Possible values are `true` or `false`.
  required final pulumi.Input<bool> blockEnabled,

  /// Whether the filter is enabled. Possible values are `true` or `false`.
  required final pulumi.Input<bool> filterEnabled,

  /// The name of the content filter.
  required final pulumi.Input<String> name,

  /// The severity threshold for the filter. Possible values are `Low`, `Medium` or `High`.
  required final pulumi.Input<String> severityThreshold,

  /// Content source to apply the content filter. Possible values are `Prompt` or `Completion`.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockEnabled': blockEnabled,
      'filterEnabled': filterEnabled,
      'name': name,
      'severityThreshold': severityThreshold,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockEnabled: pulumi.decodeInput(map['blockEnabled'], pulumi.decodeBool),
      filterEnabled: pulumi.decodeInput(
        map['filterEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      severityThreshold: pulumi.decodeInput(
        map['severityThreshold'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
